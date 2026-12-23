interface ifc; logic v; endinterface
module mid #(parameter int N = 1); ifc a[N](); endmodule
module dut; mid u(); mid #(.N(2)) w(); endmodule
