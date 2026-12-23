interface ifc; logic v; endinterface
module mid; ifc a[2](); endmodule
module dut; mid u(); mid w(); endmodule
