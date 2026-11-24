package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
  typedef struct packed { logic [3:0] a; int i; } ti;
  typedef struct packed { logic [3:0] a; bit b; } tb;
  typedef struct packed { t s; logic c; } tn;
  typedef t ta;
endpackage
module dut(input logic [3:0] x, output logic [3:0] y);
  if (1) begin : gb
    p::ti r;
    always_comb begin r.a = x; r.i = 3; end
    assign y = r.a;
  end
endmodule
