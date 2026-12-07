interface ifc; logic v; endinterface
module mid #(parameter int N = 2); localparam int L = N + 1; ifc a[L](); endmodule
module dut; mid u(); mid #(.N(4)) w(); endmodule
