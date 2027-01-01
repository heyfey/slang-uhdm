module sub (input real x);
endmodule
module top (input logic a);
  sub u [2] (.x(1.5));
endmodule
