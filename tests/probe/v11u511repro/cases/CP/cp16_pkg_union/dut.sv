package pk;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
endpackage
module top;
  pk::u x; logic y;
  assign y = x matches tagged a 4'd3 ? 1'b1 : 1'b0;
endmodule
