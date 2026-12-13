pageextension 50100 "MZRQE Customer" extends "Customer Card"
{
    trigger OnOpenPage()
    begin
        Message('App published: Hello world')
    end;
}