module c(.q({b, e}), .i(i));
  input i;
  output b;
  output e;
  assign b = i;
  assign e = ~i;
endmodule
module top(input logic x, output logic [1:0] y);
  c ci(.q(y), .i(x));
endmodule
