typedef struct packed { logic [5:0] lo; logic [5:0] hi; } pr_t;
typedef struct packed { logic [1:0] tag; pr_t [3:0] ent; } bk_t;

module m (input bk_t x, input logic v, input logic [1:0] k, output logic [5:0] y);
  assign y = v ? x.ent[k+1].lo[5:0] : '0;
endmodule
module dut (input bk_t x, input logic v, input logic [1:0] k, output logic [5:0] y);
  m u (.*);
endmodule
