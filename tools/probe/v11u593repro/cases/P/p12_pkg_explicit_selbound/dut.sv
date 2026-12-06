package pk; parameter int Q = 1; endpackage
program prg (input logic [3:0] i, output logic [1:0] o);
  import pk::Q;
  assign o = i[Q +: 2];
endprogram
module top (input logic [3:0] x, output logic [1:0] y, z);
  prg u1 (.i(x), .o(y));
  prg u2 (.i(x), .o(z));
endmodule
