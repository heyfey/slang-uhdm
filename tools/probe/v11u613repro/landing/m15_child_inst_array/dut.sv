interface ifc; logic v; endinterface
module sub (ifc p); endmodule
module dut; ifc a[2](); sub s[2](.p(a)); endmodule
