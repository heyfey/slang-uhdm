module sub (input logic x);
endmodule
module top (input logic a);
  sub u [1:0] (.x(1'b1));
endmodule
