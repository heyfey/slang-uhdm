interface ta; logic [3:0] q; endinterface
interface fi(input logic clk, ta t, output logic [3:0] o);
  always_ff @(posedge clk) o <= t.q;
endinterface
module top; endmodule
