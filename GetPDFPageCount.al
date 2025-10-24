pageextension 50100 CustomerListExt extends "Customer List"
{
    actions
    {
        addafter("C&ontact")
        {
            action(GetPageCount)
            {
                ApplicationArea = All;
                Caption = 'Get PDF Page Count';
                Image = View;
                ToolTip = 'Get the number of pages in the PDF document.';
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    PDFDocument: Codeunit "PDF Document";
                    InStr: InStream;
                    FileName: Text;
                begin
                    UploadIntoStream('Select PDF file', '', '', FileName, InStr);
                    PDFDocument.Load(InStr);
                    Message('The PDF has %1 page(s).', PDFDocument.GetPdfPageCount(InStr));
                end;
            }
        }
    }
}
