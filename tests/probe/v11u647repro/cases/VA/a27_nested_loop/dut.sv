typedef struct packed { logic [5:0] lo; logic [5:0] hi; } pr_t;
typedef struct packed { logic [1:0] tag; pr_t [3:0] ent; } bk_t;

module m (input bk_t x, output logic [1:0][1:0][5:0] y);
  for (genvar d = 0; d <= 1; d++) begin : go
    for (genvar e = 0; e <= 1; e++) begin : gi
      assign y[d][e] = x.ent[d+e].lo[5:0];
    end
  end
endmodule
module dut (input bk_t x, output logic [1:0][1:0][5:0] y);
  m u (.*);
endmodule
