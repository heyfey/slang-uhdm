module a(input x);
endmodule
// a comment before the dropped module
/* and a block comment */
module a(input y);
endmodule
module top;
  wire w;
  a i(.x(w));
endmodule
