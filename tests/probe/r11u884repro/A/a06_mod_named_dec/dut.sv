module sub (input int x);
endmodule
module top (input logic a);
  sub u [2] (.x(5));
endmodule
