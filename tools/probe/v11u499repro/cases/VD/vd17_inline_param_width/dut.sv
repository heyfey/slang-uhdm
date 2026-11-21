module top (output logic [63:0] o);
  enum {A, B} v;
  localparam int W = $bits(v);
  logic [W:0] r;
  assign r = '1;
  assign o = r;
endmodule
