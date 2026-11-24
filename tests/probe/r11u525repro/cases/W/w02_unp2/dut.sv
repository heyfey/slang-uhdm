package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
  typedef struct packed { logic [3:0] a; int i; } ti;
  typedef struct packed { logic [3:0] a; bit b; } tb;
  typedef struct packed { t s; logic c; } tn;
  typedef t ta;
endpackage
module dut(input logic [4:0] x, input logic i, output logic [4:0] y);
  p::t m [2][3];
  always_comb begin
    m = '{default: '0};
    m[0][1] = x;
    m[1][2].a = x[3:0];
  end
  assign y = m[i][1] ^ m[1][2];
endmodule
