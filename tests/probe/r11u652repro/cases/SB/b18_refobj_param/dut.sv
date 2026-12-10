module dut #(parameter int W = 8) (input logic [4:0] a, input logic [7:0] d, output logic [15:0] o);
  typedef struct packed { logic [W-1:0] a; logic [7:0] w; } r_t;
  r_t r;
  assign r = '{a: a, w: d};
  assign o = r;
endmodule
