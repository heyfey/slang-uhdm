module a #(parameter P = 1)(input x);
endmodule
module top;
  a #(.P(3)) i(.x(1'b0));
endmodule
module a #(parameter Q = 2)(input x);
endmodule
