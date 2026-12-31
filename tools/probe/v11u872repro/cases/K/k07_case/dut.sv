module a(input x);
endmodule
module A(input y);
endmodule
module top;
  a i(.x(1'b0));
  A j(.y(1'b0));
endmodule
