package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
endpackage
module dut(input logic [4:0] x, output logic [4:0] y);
  wire p::t m [2], n, q [3];
  assign m[0] = x; assign m[1] = ~x; assign n = x; assign q[0] = x; assign q[1] = x; assign q[2] = x;
  assign y = m[0] ^ m[1] ^ n ^ q[2];
endmodule
