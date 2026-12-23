interface itf #(parameter int W = 99, parameter int Z = 97) (); logic [W-1:0] a; logic [Z-1:0] z; endinterface
interface outer #(parameter int W = 8) (); itf #(5, 6) u (); endinterface
module dut (); outer #(12) o (); endmodule
