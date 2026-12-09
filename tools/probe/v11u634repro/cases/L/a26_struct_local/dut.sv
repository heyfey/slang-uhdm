module top(input logic [3:0] din, output logic [3:0] q);
  typedef struct packed { logic a; logic b; } pr_t;
  for (genvar gi = 0; gi < 4; gi++) begin : gl
    always_comb begin : pr
      pr_t tv;
      tv.a = din[gi];
      tv.b = 1'b0;
      q[gi] = tv.a;
    end
  end
endmodule
