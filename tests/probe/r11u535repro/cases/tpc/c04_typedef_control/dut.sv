module dut(input logic [31:0] a, output logic [7:0] y);
  typedef logic [7:0] t_t;
  assign y = t_t'(a);
endmodule
