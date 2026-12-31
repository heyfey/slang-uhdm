module a(input x);
endmodule
parameter int U = 3;
module a2(input y);
endmodule
module top;
  logic [U:0] v;
  a i(.x(1'b0));
endmodule
