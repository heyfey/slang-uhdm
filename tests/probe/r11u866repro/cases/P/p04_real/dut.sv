// a `real` parameter's value, REAL
module top(input logic a);
  parameter real PR = 0.5;
  foo #(.W(PR)) u1(.x(a));
endmodule
