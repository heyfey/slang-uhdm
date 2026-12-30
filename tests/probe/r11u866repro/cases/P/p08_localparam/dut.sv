// a localparam's value
module top(input logic a);
  localparam LP = 3;
  foo #(.W(LP)) u1(.x(a));
endmodule
