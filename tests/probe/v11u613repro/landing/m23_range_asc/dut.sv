interface ifc; logic v; endinterface
module mid #(parameter int N = 2); ifc a[0:N-1](); endmodule
module dut; mid u(); mid #(.N(3)) w(); endmodule
