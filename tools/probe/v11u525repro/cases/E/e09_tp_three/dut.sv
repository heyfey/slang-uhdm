module dut #(parameter type T = logic [3:0]) (input logic [3:0] a, output logic [3:0] y);
  typedef T a_t;
  typedef a_t b_t;
  typedef b_t c_t;
  c_t x;
  assign x = a;
  assign y = x;
endmodule
