codeunit 90700 "Sample Events"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Purch.-Post", OnBeforePostPurchaseDoc, '', false, false)]
    local procedure AdvancedCheckOnBeforePostPurchaseDoc(var PurchaseHeader: Record "Purchase Header")
    begin
        if (PurchaseHeader."Payment Terms Code" = '') or (PurchaseHeader."Payment Method Code" = '') or (PurchaseHeader."Payment Reference" = '') then
            Error('Advanced Checks failed');
    end;
}