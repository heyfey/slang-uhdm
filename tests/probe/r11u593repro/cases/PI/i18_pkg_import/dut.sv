package pk;
  localparam logic [3:0] C = 4'd2;
endpackage
import pk::*;
program prg (input logic [3:0] i, output logic [3:0] o);
  assign o = i & C;
endprogram
module top (input logic [3:0] x, output logic [3:0] y);
  prg u (.i(x), .o(y));
endmodule
