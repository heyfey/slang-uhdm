interface prg (input logic [3:0] i, output logic [3:0] o);
  logic [3:0] m [2];
  assign m[0] = i;
  assign m[1] = ~i;
  assign o = {m[1][2], m[0][1:0], m[1][3]};
endinterface
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg u1 (.i(x), .o(y));
  prg u2 (.i(x), .o(z));
endmodule
