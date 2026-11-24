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
module dut(input logic [3:0] x, output logic [3:0] y, output logic z);
  p::t m [2];
  always_comb begin
    m[0].a = x; m[0].b = 1'b0;
    m[1] = '0;
  end
  assign y = m[0].a | m[1].a;
  assign z = m[1].b;
endmodule
