program prg (input logic [3:0] i, output wire [3:0] o, output wire [3:0] p);
  assign #2 o = i;
  assign (strong0, weak1) p = i;
endprogram
module top (input logic [3:0] x, output wire [3:0] y, z, w, v);
  prg u1 (.i(x), .o(y), .p(w));
  prg u2 (.i(x), .o(z), .p(v));
endmodule
