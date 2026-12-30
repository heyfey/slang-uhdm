// an `integer` parameter's value
module top(input logic a);
  parameter integer PI = 5;
  foo #(.W(PI)) u1(.x(a));
endmodule
