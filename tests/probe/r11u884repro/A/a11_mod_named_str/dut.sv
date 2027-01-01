module sub (input logic [7:0] x);
endmodule
module top (input logic a);
  sub u [2] (.x(8'hA5));
endmodule
