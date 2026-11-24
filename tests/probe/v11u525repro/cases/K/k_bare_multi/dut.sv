package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
endpackage
module dut(input logic [4:0] x, output logic [4:0] y);
  p::t m [2], n [2];
  assign m[0] = x; assign m[1] = ~x; assign n[0] = x; assign n[1] = x;
  assign y = m[0] ^ m[1] ^ n[0];
endmodule
