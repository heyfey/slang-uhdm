module dut #(parameter int W = 8) (input logic [4:0] a, input logic [7:0] d, output logic [15:0] o);
  typedef struct packed { logic [4:0] m; logic s; } t_t;
  typedef struct packed { logic [W-1:0] a; logic [7:0] w; } r_t;
  if (1) begin : g
    t_t x;
    assign x = '{m: a, s: 1'b1};
  end
  r_t r;
  assign r = '{a: g.x.m, w: d};
  assign o = r;
endmodule
