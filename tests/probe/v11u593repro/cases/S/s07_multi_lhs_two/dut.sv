program prg (input logic [3:0] i, output logic [3:0] o, output logic [3:0] p);
  assign o = i, p = ~i;
endprogram
module top (input logic [3:0] x, output logic [3:0] y, z, w, v);
  prg u1 (.i(x), .o(y), .p(w));
  prg u2 (.i(x), .o(z), .p(v));
endmodule
