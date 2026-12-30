// a string parameter's value
module top(input logic a);
  parameter PS = "OPT";
  foo #(.W(PS)) u1(.x(a));
endmodule
