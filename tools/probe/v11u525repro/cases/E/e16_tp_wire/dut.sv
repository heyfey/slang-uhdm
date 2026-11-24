module dut #(parameter type T = logic [3:0]) (input logic [7:0] a, output logic [7:0] y);
  typedef T [1:0] p_t;
  typedef p_t e_t;
  wire e_t x;
  assign x = a;
  assign y = x;
endmodule
