module dut #(parameter int W = 8) (input logic [4:0] a, input logic [7:0] d, output logic [15:0] o);
  typedef enum logic [W-1:0] { E0, E1 } e_t;
  typedef struct packed { e_t m; logic s; } t_t;
  typedef struct packed { e_t a; logic [7:0] w; } r_t;
  t_t x;
  r_t r;
  assign x = '{m: E1, s: 1'b1};
  assign r = '{a: x.m, w: d};
  assign o = r;
endmodule
