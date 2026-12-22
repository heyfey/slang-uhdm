module top(output [7:0] o);
  parameter P = 4'b1x0x;
  logic [7:0] v;
  assign v = P;
  assign o = v;
endmodule
