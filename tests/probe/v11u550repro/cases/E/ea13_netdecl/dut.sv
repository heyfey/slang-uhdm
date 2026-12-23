// v11u550 E/ea13_netdecl
module top(output logic [15:0] q);
  enum {A = 3, B} e;
  wire [15:0] w = B;
  assign q = w;
endmodule
