package pk;
  parameter P = 4'b1x0x;
endpackage
module top(output [7:0] o);
  assign o = pk::P;
endmodule
