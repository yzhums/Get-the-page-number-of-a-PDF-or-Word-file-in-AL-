tableextension 50102 DocumentAttachmentExt extends "Document Attachment"
{
    fields
    {
        field(50100; PageCount; Integer)
        {
            Caption = 'Page Count';
            Editable = false;
            DataClassification = CustomerContent;
        }
    }
}
pageextension 50102 DocumentAttachmentDetailsExt extends "Document Attachment Details"
{
    layout
    {
        addafter("File Type")
        {
            field(PageCount; Rec.PageCount)
            {
                ApplicationArea = All;
                Caption = 'Page Count';
                Editable = false;
                ToolTip = 'The number of pages in the document';
            }
        }
    }
}
pageextension 50113 DocAttachmentListFactboxExt extends "Doc. Attachment List Factbox"
{
    layout
    {
        addafter("File Extension")
        {
            field(PageCount; Rec.PageCount)
            {
                ApplicationArea = All;
                Caption = 'Page Count';
                Editable = false;
                ToolTip = 'The number of pages in the document';
            }
        }
    }
}
codeunit 50102 AttachmentHandler
{
    [EventSubscriber(ObjectType::Table, Database::"Document Attachment", OnBeforeSaveAttachment, '', false, false)]
    local procedure OnBeforeSaveAttachment(var DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef; var FileName: Text; var TempBlob: Codeunit "Temp Blob")
    var
        PDFDocument: Codeunit "PDF Document";
        InStr: InStream;
        OutStr: OutStream;
        PageCount: Integer;
        FileManagement: Codeunit "File Management";
        DocumentReportMgt: Codeunit "Document Report Mgt.";
        WordTempBlob: Codeunit "Temp Blob";
    begin
        PageCount := 0;
        if FileManagement.GetFileNameMimeType(FileName) = 'application/pdf' then begin
            TempBlob.CreateInStream(InStr);
            PDFDocument.Load(InStr);
            PageCount := PDFDocument.GetPdfPageCount(InStr);
            DocumentAttachment.PageCount := PageCount;
        end;
        if FileManagement.GetFileNameMimeType(FileName) = 'application/vnd.openxmlformats-officedocument.wordprocessingml.document' then begin
            TempBlob.CreateInStream(InStr);
            WordTempBlob.CreateOutStream(OutStr);
            CopyStream(OutStr, InStr);
            DocumentReportMgt.ConvertWordToPdf(WordTempBlob, 0);
            WordTempBlob.CreateInStream(InStr);
            PDFDocument.Load(InStr);
            PageCount := PDFDocument.GetPdfPageCount(InStr);
            DocumentAttachment.PageCount := PageCount;
        end;
    end;
}
