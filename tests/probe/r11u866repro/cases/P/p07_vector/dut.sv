// a ranged parameter's value
module top(input logic a);
  parameter [3:0] PV = 4'd5;
  foo #(.W(PV)) u1(.x(a));
endmodule
