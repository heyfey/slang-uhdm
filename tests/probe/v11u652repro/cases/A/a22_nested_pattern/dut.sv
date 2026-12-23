module dut #(parameter int W = 8) (input logic [4:0] a, input logic [7:0] d, output logic [19:0] o);
  typedef struct packed { logic [4:0] m; logic s; } t_t;
  typedef struct packed { logic [W-1:0] p; logic [3:0] q; } in_t;
  typedef struct packed { in_t a; logic [7:0] w; } r_t;
  t_t x;
  r_t r;
  assign x = '{m: a, s: 1'b1};
  assign r = '{a: '{p: x.m, q: 4'h0}, w: d};
  assign o = r;
endmodule
