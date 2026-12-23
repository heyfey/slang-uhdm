typedef struct packed { logic [5:0] lo; logic [5:0] hi; } pr_t;
typedef struct packed { logic [1:0] tag; pr_t [3:0] ent; } bk_t;
module m #(parameter int K = 2) (input logic [1:0] k, output bk_t q);
  for (genvar d = 2; d <= 3; d++) begin : gl
    assign q.ent[d-2].lo[5:0] = {4'd0, k} & '1;
  end
endmodule
module dut (input logic [1:0] k, output bk_t q);
  m u (.*);
endmodule
