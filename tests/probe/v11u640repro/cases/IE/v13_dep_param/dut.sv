interface itf #(parameter int W = 9, parameter int Z = W * 2) (); logic [Z-1:0] a; endinterface
module dut #(parameter int Z = 3) (); itf #(4) u (); endmodule
