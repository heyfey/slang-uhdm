module top (input logic [3:0] d, output logic [3:0] q);
  struct {
    struct { logic [3:0] x; logic y; } m[2];
    logic b;
  } v;
  assign v.m[0].x = d;
  assign q = v.m[0].x;
endmodule
