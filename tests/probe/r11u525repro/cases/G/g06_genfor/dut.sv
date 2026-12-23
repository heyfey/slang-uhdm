package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
  typedef struct packed { logic [3:0] a; int i; } ti;
  typedef struct packed { logic [3:0] a; bit b; } tb;
  typedef struct packed { t s; logic c; } tn;
  typedef t ta;
endpackage
module dut(input logic [4:0] x, output logic [9:0] y);
  for (genvar k = 0; k < 2; k++) begin : gf
    p::t r;
    assign r = x ^ 5'(k);
    assign y[k*5 +: 5] = r;
  end
endmodule
