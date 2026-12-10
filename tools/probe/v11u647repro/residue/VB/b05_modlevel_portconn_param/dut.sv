typedef struct packed { logic [5:0] lo; logic [5:0] hi; } pr_t;
typedef struct packed { logic [1:0] tag; pr_t [3:0] ent; } bk_t;
module s (input logic [5:0] a, output logic [5:0] b);
  assign b = a;
endmodule
module m #(parameter int K = 2) (input bk_t x, input logic [1:0] k, output logic [5:0] y);
  s us (.a(x.ent[K-1].lo[5:0]), .b(y));
endmodule
module dut (input bk_t x, input logic [1:0] k, output logic [5:0] y);
  m u (.*);
endmodule
