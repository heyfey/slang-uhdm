module top (input logic [3:0] d, output logic [3:0] q);
  struct {
    logic [3:0] m[2];
    logic b;
  } v;
  assign v.m[0] = d;
  assign q = v.m[0];
endmodule
