package pk; parameter logic [3:0] Q = 4'd6; endpackage
program prg (input logic [3:0] i, output logic [3:0] o);
  import pk::Q;
  assign o = i | Q;
endprogram
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg u1 (.i(x), .o(y));
  prg u2 (.i(x), .o(z));
endmodule
