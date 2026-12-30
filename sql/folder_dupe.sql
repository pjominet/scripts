create proc [taxtool].[spDuplicateFolder] @folderId int,
                                          @chosenPrefix varchar(512),
                                          @newFolderIdOut int output	
as
begin	
	declare @fieldId int
	declare @labelResourceId int
	declare @tooltipResourceId int
	declare @newFolderId int

	declare @folderTypeId int

	set @folderTypeId = (select FolderTypeId 
	                     from taxtool.Folders 
	                     where FolderId = @folderId)

	-- duplicate folder
	insert into taxtool.Folders (Name, ParentFolderId, FolderTypeId)
	select concat(Name, @chosenPrefix), ParentFolderId, FolderTypeId 
	from taxtool.Folders
	where FolderId = @folderId
	set @newFolderId = @@identity
	
	-- duplicate folder items based on their content
	if @folderTypeId = 1
	begin
		declare fields_cursor cursor for   
			select f.fieldid, f.labelresourceid, f.tooltipresourceid
			from taxtool.Fields f
			where f.folderid = @folderid

			open fields_cursor  
				fetch next from fields_cursor into @fieldId, @labelResourceId, @tooltipResourceId
				while @@fetch_status = 0  begin
					-- resource for LabelResource
					insert into taxtool.Resources default values
					declare @newLabelResourceId int = @@identity
					insert into taxtool.ResourceTranslated (ResourceId, LanguageId, Label)
					select @newLabelResourceId, LanguageId, Label from taxtool.ResourceTranslated
					where ResourceId = @labelResourceId

					-- resource for TooltipResource
					insert into taxtool.Resources default values
					declare @newTooltipResourceId int = @@identity
					insert into taxtool.ResourceTranslated (ResourceId, LanguageId, Label)
					select @newTooltipResourceId, LanguageId, Label from taxtool.ResourceTranslated
					where ResourceId = @tooltipResourceId

					insert into taxtool.Fields (FieldTypeId, TemplateId, TemplateTypeId, LabelResourceId, ListId, TooltipResourceId, Id, CanRetrievePreviousYear, IsReadOnly, IsGlobal, HasPartner, IsMandatory, FolderId)
					select f.FieldTypeId, f.TemplateId, f.TemplateTypeId, @newLabelResourceId, f.ListId, @newTooltipResourceId, CONCAT(f.Id, @chosenPrefix), f.CanRetrievePreviousYear, f.IsReadOnly, f.IsGlobal, f.HasPartner, f.IsMandatory, @newFolderId 
					from taxtool.Fields f
					where f.FieldId = @fieldId

					print 'Duplicating field : ' + convert(varchar, @fieldId )
					fetch next from fields_cursor into @fieldId, @labelResourceId, @tooltipResourceId
				end
			close fields_cursor 
		deallocate fields_cursor
	end
	else if @folderTypeId = 2
	begin
		declare @businessRuleId int

		declare rules_cursor cursor for   
			select br.BusinessRuleId
			from taxtool.BusinessRules br
			where br.FolderId = @folderId

			open rules_cursor  
				fetch next from rules_cursor into @businessRuleId
				while @@fetch_status = 0  begin

					insert into taxtool.BusinessRules(XML, Name, BusinessRuleTypeId, Active, FolderId, SortOrder, HasPartner, ImpositionType, TaxPayerFiscalClass, PartnerFiscalClass, HasRatio, IsResident, IsFiduciary)
					select br.XML, br.Name, BusinessRuleTypeId, br.Active, @newFolderId, br.SortOrder, br.HasPartner, br.ImpositionType, br.TaxPayerFiscalClass, br.PartnerFiscalClass, br.HasRatio, br.IsResident, br.IsFiduciary
					from taxtool.BusinessRules br
					where br.BusinessRuleId = @businessRuleId

					fetch next from rules_cursor into @businessRuleId

				end
			close rules_cursor 
		deallocate rules_cursor
	end
	else if @folderTypeId = 3
	begin 
        
    end
	else if @folderTypeId = 4
    begin
        
    end
	
	set @newFolderIdOut = @newFolderId
	 
	return @newFolderId 
end
