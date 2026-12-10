typedef struct packed { logic [5:0] lo; logic [5:0] hi; } pr_t;
typedef struct packed { logic [1:0] tag; pr_t [3:0] ent; } bk_t;

module m (input logic c, input bk_t x, output logic [1:0][5:0] y);
  for (genvar d = 2; d <= 3; d++) begin : gl
    always_ff @(posedge c) y[d-2] <= x.ent[d-2].lo[5:0];
  end
endmodule
module dut (input logic c, input bk_t x, output logic [1:0][5:0] y);
  m u (.*);
endmodule
