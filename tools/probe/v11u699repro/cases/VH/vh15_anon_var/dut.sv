module top (input logic [3:0] d, output logic [3:0] q);
  struct {
    struct { logic [3:0] a; logic c; } slot[2];
    logic v;
  } pk;
  assign pk.slot[0].a = d;
  assign q = pk.slot[0].a;
endmodule
