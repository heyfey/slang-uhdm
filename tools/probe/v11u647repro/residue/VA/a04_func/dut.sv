typedef struct packed { logic [5:0] lo; logic [5:0] hi; } pr_t;
typedef struct packed { logic [1:0] tag; pr_t [3:0] ent; } bk_t;

module m #(parameter int K = 2) (input bk_t x, input logic v, output logic [1:0][5:0] y);
  function automatic int fi(int q); return q-2; endfunction
  for (genvar d = 2; d <= 3; d++) begin : gl
    assign y[d-2] = x.ent[fi(d)].lo[5:0];
  end
endmodule
module dut (input bk_t x, input logic v, output logic [1:0][5:0] y);
  m u (.*);
endmodule
