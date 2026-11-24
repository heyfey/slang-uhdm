package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
  typedef struct packed { logic [3:0] a; int i; } ti;
  typedef struct packed { logic [3:0] a; bit b; } tb;
  typedef struct packed { t s; logic c; } tn;
  typedef t ta;
endpackage
module dut(input logic [3:0] x, output logic [3:0] y);
  p::ti m [2];
  always_comb begin
    m[0].a = x; m[0].i = 1;
    m[1].a = ~x; m[1].i = 2;
  end
  assign y = m[0].a ^ m[1].a;
endmodule
