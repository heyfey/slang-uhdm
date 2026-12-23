typedef struct packed { logic [5:0] lo; logic [5:0] hi; } pr_t;
typedef struct packed { logic [1:0] tag; pr_t [3:0] ent; } bk_t;
typedef struct packed { logic sel; bk_t [1:0] blk; } top_t;
typedef struct packed { top_t [1:0] t; } big_t;

module m #(parameter int K = 2) (input big_t x, input logic v, output logic [1:0][5:0] y);
  for (genvar d = 2; d <= 3; d++) begin : gl
    assign y[d-2] = x.t[0].blk[1].ent[d-2].lo[5:0];
  end
endmodule
module dut (input big_t x, input logic v, output logic [1:0][5:0] y);
  m u (.*);
endmodule
