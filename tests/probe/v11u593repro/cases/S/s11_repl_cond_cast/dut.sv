program prg (input logic [3:0] i, output logic [3:0] o);
  logic [7:0] w;
  assign w = {2{i}};
  assign o = i[0] ? 4'(w[7:4]) : {i[1:0], 2'b01};
endprogram
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg u1 (.i(x), .o(y));
  prg u2 (.i(x), .o(z));
endmodule
