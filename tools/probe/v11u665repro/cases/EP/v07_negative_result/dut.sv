module dut (output int o);
  localparam S = 4;
  typedef enum int { C = S - 5, D } e_t;
  assign o = C;
endmodule
