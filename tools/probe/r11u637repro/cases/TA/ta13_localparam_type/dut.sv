module dut #(parameter int W = 2) (input logic [W+1:0] i, output logic [W+1:0] o);
  typedef struct packed { logic [W-1:0] a; } n_t;
  typedef struct packed { n_t a; logic [1:0] b; } s_t;
  localparam type T = s_t;
  T x;
  assign x = i;
  assign o = x;
endmodule
