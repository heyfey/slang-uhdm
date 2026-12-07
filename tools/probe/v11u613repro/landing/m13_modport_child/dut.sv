interface ifc; logic v; modport mp(input v); endinterface
module sub (ifc.mp p); endmodule
module dut; ifc a[2](); sub s0(.p(a[0])); sub s1(.p(a[1])); endmodule
