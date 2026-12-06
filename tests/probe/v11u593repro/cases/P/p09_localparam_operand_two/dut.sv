program prg (input logic [3:0] i, output logic [3:0] o);
  localparam logic [3:0] L = 4'd2;
  assign o = i + L;
endprogram
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg u1 (.i(x), .o(y));
  prg u2 (.i(x), .o(z));
endmodule
