package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
  typedef struct packed { logic [3:0] a; int i; } ti;
  typedef struct packed { logic [3:0] a; bit b; } tb;
  typedef struct packed { t s; logic c; } tn;
  typedef t ta;
endpackage
module sub(input logic [4:0] x, output logic [4:0] y);
  p::t m [3];
  for (genvar k = 0; k < 3; k++) begin : g
    assign m[k] = x + 5'(k);
  end
  assign y = m[0] ^ m[2];
endmodule
module dut(input logic [4:0] x, output logic [4:0] y0, output logic [4:0] y1);
  sub u0(.x(x), .y(y0));
  sub u1(.x(~x), .y(y1));
endmodule
