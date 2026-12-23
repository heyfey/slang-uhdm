module dut #(parameter int N = 4) (output logic [31:0] o);
  localparam int W = N * 2;
  localparam int H = W / 2;
  typedef logic [W-1:H] t_t;
  typedef struct packed { t_t a; logic b; } s_t;
  s_t x;
  assign o = x;
endmodule
