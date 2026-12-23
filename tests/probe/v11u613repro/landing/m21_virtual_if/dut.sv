interface ifc; logic v; endinterface
class C; virtual ifc vi; endclass
module dut; ifc a[2](); C c; initial begin c = new; c.vi = a[0]; end endmodule
