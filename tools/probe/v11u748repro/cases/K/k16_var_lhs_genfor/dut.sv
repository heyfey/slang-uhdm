module dut(input logic [2:0] a, output logic o);
  typedef struct packed { logic b; logic c; } in_t;
  typedef struct packed { in_t inr; logic y; } pr_t;
  pr_t [2:0] v;
  for (genvar i = 0; i < 3; i++) begin : g
    assign v[i].inr.b = a[i];
    assign v[i].inr.c = 1'b0;
    assign v[i].y = ~a[i];
  end
  assign o = v[1].inr.b;
endmodule
