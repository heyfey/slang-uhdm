package p;
  typedef logic [3:0] nib_t;
endpackage
module top(input logic [3:0] d, output logic [15:0] o);
  p::nib_t [1:0] r [2];
  assign r[0][0] = d;
  assign r[0][1] = ~d;
  assign r[1][1] = d ^ 4'h5;
  assign r[1][0] = 4'h3;
  assign o = {r[0], r[1]};
endmodule
