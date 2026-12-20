module dut(input logic a, output logic o);
  typedef struct packed { logic x; logic y; } pr_t;
  pr_t v2 [2][2];
  assign v2[1][0].x = a;
  assign v2[1][0].y = ~a;
  assign o = v2[1][0].x;
endmodule
