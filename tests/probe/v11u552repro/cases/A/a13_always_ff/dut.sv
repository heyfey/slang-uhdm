interface intf #(parameter int W = 32) ();
  logic [W-1:0] d;
  logic [W-1:0] e [2];
  modport mp (input d, e);
endinterface
module m(intf p, input logic clk, output logic [15:0] o);
  localparam HALF = 16;
  always_ff @(posedge clk) o <= p.d[HALF-:HALF];
endmodule
module top(output logic [15:0] o);
  intf #(.W(32)) i0 (); logic clk; m u (.p(i0), .clk(clk), .o(o));
endmodule
