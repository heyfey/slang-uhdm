module top (input logic [3:0] d, output logic [3:0] q);
  struct { union { logic [3:0] a; logic [1:0] c; } slot[2]; logic v; } pk;
  assign pk.slot[1].a = d;
  assign q = pk.slot[1].a;
endmodule
