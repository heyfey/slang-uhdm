typedef struct packed { logic [5:0] lo; logic [5:0] hi; } pr_t;
typedef struct packed { logic [1:0] tag; pr_t [3:0] ent; } bk_t;

module m #(parameter int K = 2) (input logic [5:0] z, input logic [5:0] w, output bk_t q);
  for (genvar d = 2; d <= 3; d++) begin : gl
    always_comb q.ent[d-2].lo[5:0] = z;
  end
endmodule
module dut (input logic [5:0] z, input logic [5:0] w, output bk_t q);
  m u (.*);
endmodule
