pageextension 50100 CustomerListExt extends "Customer List"
{
    actions
    {
        addafter("C&ontact")
        {
            action(GetPageCount)
            {
                ApplicationArea = All;
                Caption = 'Get Word Page Count';
                Image = View;
                ToolTip = 'Get the number of pages in the Word document.';
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    PDFDocument: Codeunit "PDF Document";
                    InStr: InStream;
                    OutStr: OutStream;
                    FileName: Text;
                    FileMgt: Codeunit "File Management";
                    TempBlob: Codeunit "Temp Blob";
                    DocumentReportMgt: Codeunit "Document Report Mgt.";
                begin
                    TempBlob.CreateOutStream(OutStr);
                    FileMgt.BLOBImport(TempBlob, FileName);
                    DocumentReportMgt.ConvertWordToPdf(TempBlob, 0);
                    TempBlob.CreateInStream(InStr);
                    PDFDocument.Load(InStr);
                    Message('The Word document has %1 page(s).', PDFDocument.GetPdfPageCount(InStr));
                end;
            }
        }
    }
}
