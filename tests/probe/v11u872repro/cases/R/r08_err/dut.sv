module a(input x);
endmodule
module a(input y);
  assign q = undeclared_fn(y);
endmodule
module top;
  a i(.x(1'b0));
endmodule
