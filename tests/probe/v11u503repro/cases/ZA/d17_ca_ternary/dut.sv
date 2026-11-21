module top(input logic c, output logic [7:0] o);
  assign o = c ? 4'bx1 : 4'b0;
endmodule
