module top (input logic [3:0] d, output logic [3:0] q);
  struct { logic [3:0] slot[2]; logic v; } t;
  assign t.slot[1] = d;
  assign q = t.slot[1];
endmodule
