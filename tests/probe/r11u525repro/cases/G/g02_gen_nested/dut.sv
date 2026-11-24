package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
  typedef struct packed { logic [3:0] a; int i; } ti;
  typedef struct packed { logic [3:0] a; bit b; } tb;
  typedef struct packed { t s; logic c; } tn;
  typedef t ta;
endpackage
module dut(input logic [4:0] x, output logic [4:0] y);
  if (1) begin : gb
    p::tn r;
    always_comb begin
      r.s = x;
      r.c = 1'b0;
    end
    assign y = r.s;
  end
endmodule
