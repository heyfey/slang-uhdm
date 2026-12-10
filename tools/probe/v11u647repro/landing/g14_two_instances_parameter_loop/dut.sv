typedef struct packed { logic [5:0] lo; logic [5:0] hi; } pr_t;
typedef struct packed { logic [1:0] tag; pr_t [3:0] ent; } bk_t;

module m #(parameter int K = 2) (input bk_t x, input logic v, output logic [1:0][5:0] y);
  for (genvar d = K; d <= K+1; d++) begin : gl
    assign y[d-K] = x.ent[d-K].lo[5:0];
  end
endmodule
module dut (input bk_t x, input logic v, output logic [1:0][5:0] y, output logic [1:0][5:0] z);
  m #(.K(2)) u0 (.x(x), .v(v), .y(y));
  m #(.K(1)) u1 (.x(x), .v(v), .y(z));
endmodule
