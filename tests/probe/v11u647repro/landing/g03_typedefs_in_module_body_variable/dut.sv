module m #(parameter int K = 2) (input logic [49:0] xi, input logic v, output logic [1:0][5:0] y);
  typedef struct packed { logic [5:0] lo; logic [5:0] hi; } pr_t;
  typedef struct packed { logic [1:0] tag; pr_t [3:0] ent; } bk_t;
  bk_t x;
  assign x = xi;
  for (genvar d = 2; d <= 3; d++) begin : gl
    assign y[d-2] = x.ent[d-2].lo[5:0];
  end
endmodule
module dut (input logic [49:0] xi, input logic v, output logic [1:0][5:0] y);
  m u (.*);
endmodule
