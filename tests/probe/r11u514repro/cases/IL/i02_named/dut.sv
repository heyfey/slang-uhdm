module mod(input x);
endmodule
module top;
  logic p, q;
  mod a(.x(p)), b(.x(q));
endmodule
