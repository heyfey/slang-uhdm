module dut(input logic a, output logic o);
  typedef struct packed { logic b; logic c; } in_t;
  typedef struct packed { in_t inr; logic y; } pr_t;
  pr_t [2:0] v;
  assign v[1].inr.b = a;
  assign v[1].inr.c = a;
  assign v[1].y = ~a;
  assign v[0] = '0;
  assign v[2] = '0;
  assign o = v[1].inr.b;
endmodule
