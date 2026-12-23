module dut (input logic [4:0] a, input logic [7:0] d, output logic [15:0] o);
  typedef struct packed { logic [4:0] m; logic s; } t_t;
  t_t x;
  assign x = '{m: a, s: 1'b1};
  for (genvar i = 7; i < 8; i++) begin : g
    typedef struct packed { logic [i:0] a; logic [7:0] w; } r_t;
    r_t r;
    assign r = '{a: x.m, w: d};
    assign o = r;
  end
endmodule
