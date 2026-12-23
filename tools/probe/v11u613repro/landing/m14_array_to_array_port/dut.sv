interface ifc; logic v; endinterface
module sub (ifc p[2]); endmodule
module dut; ifc a[2](); sub s(.p(a)); endmodule
