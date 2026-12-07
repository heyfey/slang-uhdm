interface ifc; logic v; endinterface
module leaf (ifc p[2]); endmodule
module mid; ifc a[2](); leaf l(.p(a)); endmodule
module dut; mid u(); mid w(); endmodule
