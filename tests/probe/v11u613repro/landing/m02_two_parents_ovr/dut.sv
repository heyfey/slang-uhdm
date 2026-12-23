interface ifc; logic v; endinterface
module mid #(parameter int N = 2); ifc a[N](); endmodule
module dut; mid u(); mid #(.N(3)) w(); endmodule
