module dut(input logic [14:0] x, output logic [14:0] y);
  typedef struct packed { logic [3:0] a; logic b; } t;
  wire t [2:0] w1, w2, w3;
  assign w1 = x; assign w2 = ~x; assign w3 = x;
  assign y = w1 ^ w2 ^ w3;
endmodule
