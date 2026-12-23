module top (input logic [3:0] d, output logic [3:0] q);
  struct { struct { struct { logic [3:0] a; logic c; } slot[2]; logic k; } r; logic v; } pk;
  assign pk.r.slot[1].a = d;
  assign q = pk.r.slot[1].a;
endmodule
