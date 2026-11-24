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
module dut(input logic [3:0] x, output logic [3:0] y);
  p::tu m [2];
  assign m[0].a = x; assign m[1].a = ~x;
  assign m[0].b = 1'b0; assign m[1].b = 1'b1;
  assign y = m[0].a ^ m[1].a;
endmodule
