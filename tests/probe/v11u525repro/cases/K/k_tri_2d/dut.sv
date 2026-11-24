package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
  typedef t ta;
  typedef ta taa;
  typedef logic [3:0] w_t;
  typedef struct packed { w_t a; reg b; } tw;
  typedef struct packed { logic [1:0][1:0] a; logic b; } tpd;
  typedef struct packed signed { logic [3:0] a; logic b; } tsg;
  typedef struct packed { logic [3:0] a; logic [1:0] e; } tenumless;
  typedef struct { logic [3:0] a; logic b; } tu;
endpackage
module dut(input logic [4:0] x, output logic [4:0] y);
  tri p::t m [2][2];
  assign m[0][0] = x; assign m[1][1] = ~x; assign m[0][1] = x; assign m[1][0] = x;
  assign y = m[0][0] ^ m[1][1];
endmodule
