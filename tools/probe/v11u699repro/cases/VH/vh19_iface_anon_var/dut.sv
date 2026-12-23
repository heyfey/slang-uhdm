interface zi;
  struct { struct { logic [3:0] a; logic c; } slot[2]; logic v; } pk;
endinterface
module top (input logic [3:0] d, output logic [3:0] q);
  zi u();
  assign u.pk.slot[1].a = d;
  assign q = u.pk.slot[1].a;
endmodule
