module dut #(parameter int W = 8) (input logic [7:0] d, output logic [15:0] o);
  typedef struct packed { logic [4:0] A; logic s; } c_t;
  localparam c_t C = '{A: 5'd3, s: 1'b1};
  c_t v;
  assign v = C;
  typedef struct packed { logic [W-1:0] a; logic [7:0] w; } r_t;
  r_t r;
  assign r = '{a: v.A[3:0], w: d};
  assign o = r;
endmodule
