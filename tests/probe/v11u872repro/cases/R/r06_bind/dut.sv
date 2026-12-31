module a(input x);
endmodule
module a(input x, input y);
endmodule
module chk(input x);
endmodule
module top;
  logic s;
  a i(.x(s));
endmodule
bind a chk c(.x(x));
