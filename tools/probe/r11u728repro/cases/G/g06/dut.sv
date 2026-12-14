module dut (output logic [257:0] o);
  localparam int unsigned W = 256;
  localparam logic [71:0] A = 72'h4c_5254_435f_434C_3801;
  localparam logic [15:0] B = 16'h0001;
  typedef struct packed { logic m; logic [W-1:0] x; logic n; } s_t;
  localparam s_t C = '{m: 1'b0, x: W'({A, B}), n: 1'b1};
  assign o = C;
endmodule
