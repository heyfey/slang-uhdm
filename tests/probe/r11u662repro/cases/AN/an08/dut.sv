typedef logic [4:0] S5;
module top (input logic x, input S5 b, output logic [3:0] o);
  assign o = x ? b[3:0] : 4'd0;
endmodule
