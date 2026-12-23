typedef struct packed { logic [5:0] lo; logic [5:0] hi; } pr_t;
typedef struct packed { logic [1:0] tag; pr_t [3:0] ent; } bk_t;

module m #(parameter int K = 2) (input bk_t x, output logic [1:0][5:0] y);
  for (genvar d = 2; d <= 3; d++) begin : gl
    assign y[d-2] = x.ent[d-K].lo[5:0];
  end
endmodule
module dut (input bk_t x, output logic [1:0][5:0] y, output logic [1:0][5:0] y2);
  m #(.K(2)) u (.x(x), .y(y));
  m #(.K(1)) u2 (.x(x), .y(y2));
endmodule
