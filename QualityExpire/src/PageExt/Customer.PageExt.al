pageextension 50100 "MZRQE Customer" extends "Customer List"
{
    trigger OnOpenPage()
    begin
        Message('App published: Hello world')
    end;
}