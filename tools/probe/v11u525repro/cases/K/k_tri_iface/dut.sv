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
interface ifc;
  tri p::t m [2];
endinterface
module dut(input logic [4:0] x, output logic [4:0] y);
  ifc i();
  assign i.m[0] = x; assign i.m[1] = ~x;
  assign y = i.m[0] & i.m[1];
endmodule
