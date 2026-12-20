module dut(input logic a, output logic o);
  typedef struct packed { logic x; logic y; } pr_t;
  localparam int K = 0;
  pr_t [2:0] v;
  assign v[K+1].x = a;
  assign v[K+1].y = ~a;
  assign v[0] = '0;
  assign v[2] = '0;
  assign o = v[1].x;
endmodule
