interface ifc; logic v; endinterface
module leaf #(parameter int N = 2); ifc a[N](); endmodule
module mid #(parameter int M = 2); leaf #(.N(M)) l(); endmodule
module dut; mid #(.M(3)) u(); endmodule
