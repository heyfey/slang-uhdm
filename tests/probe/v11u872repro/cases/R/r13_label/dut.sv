module a(input x);
endmodule : a
module a(input y);
endmodule : a
module top;
  a i(.x(1'b0));
endmodule : top
