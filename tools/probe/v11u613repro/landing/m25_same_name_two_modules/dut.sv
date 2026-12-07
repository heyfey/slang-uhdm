interface ifc; logic v; endinterface
module m1; ifc a[2](); endmodule
module m2; ifc a[3](); endmodule
module dut; m1 u(); m2 w(); endmodule
