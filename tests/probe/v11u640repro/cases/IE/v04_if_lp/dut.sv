interface itf #(parameter int Z = 97) (); localparam int W = Z + 1; logic [W-1:0] a; endinterface
module dut #(parameter int W = 8) (); itf #(6) u (); endmodule
