// abstains: a select of a parameter
module top(input logic a);
  parameter [3:0] PV = 4'd5;
  foo u1(.x(PV[1]));
endmodule
