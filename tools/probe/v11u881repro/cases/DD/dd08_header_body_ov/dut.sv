module top;
  sub #(.P(9)) u();
endmodule

module sub #(parameter P = 1);
  parameter P = 2;
endmodule
