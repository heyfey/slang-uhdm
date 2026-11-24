package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
  typedef struct packed { logic [3:0] a; int i; } ti;
  typedef struct packed { logic [3:0] a; bit b; } tb;
  typedef struct packed { t s; logic c; } tn;
  typedef t ta;
endpackage
module dut(input logic [4:0] x, output logic [4:0] y);
  p::tn m [2];
  always_comb begin
    m[0].s = x; m[0].c = 1'b0;
    m[1].s = ~x; m[1].c = 1'b1;
  end
  assign y = m[0].s ^ m[1].s;
endmodule
