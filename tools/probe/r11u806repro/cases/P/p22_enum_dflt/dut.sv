module dut(input logic [7:0] a, output logic [7:0] y);
  typedef enum logic { E0, E1 } e_t;
  assign y = '{7: a[0], default: E1};
endmodule
