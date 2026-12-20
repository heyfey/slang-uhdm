module dut(input logic a, output logic o);
  typedef struct packed { logic x; logic y; } pr_t;
  pr_t [2:0] v;
  always_comb begin
    v = '0;
    v[1].x = a;
    v[1].y = ~a;
  end
  assign o = v[1].x;
endmodule
