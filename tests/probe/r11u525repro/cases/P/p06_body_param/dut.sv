package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
endpackage
module dut #(parameter int N = 2) (input logic [4:0] x, output logic [9:0] y);
  p::t [N-1:0] q;
  assign q[0] = x; assign q[1] = ~x;
  assign y = q;
endmodule
