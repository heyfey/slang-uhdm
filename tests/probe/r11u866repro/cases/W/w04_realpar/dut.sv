// a real parameter as the whole actual
module top(input logic a);
  parameter real PR = 1.5;
  foo u1(.x(PR));
endmodule
