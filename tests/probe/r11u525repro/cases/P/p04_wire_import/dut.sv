package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
endpackage
module dut import p::*; (input logic [4:0] x, output logic [14:0] y);
  wire t [2:0] w;
  assign w[0] = x; assign w[1] = ~x; assign w[2] = '0;
  assign y = w;
endmodule
