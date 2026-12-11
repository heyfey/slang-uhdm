module dut (output int o);
  localparam S = 4;
  typedef enum int { C = 1 + S, D } e_t;
  assign o = C;
endmodule
