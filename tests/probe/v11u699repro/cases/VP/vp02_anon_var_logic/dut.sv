module top (input logic [3:0] d, output logic [3:0] q);
  struct { logic [3:0] slot[2]; logic v; } P;
  assign P.slot[1] = d;
  assign q = d ^ P.slot[1];
endmodule
