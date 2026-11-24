module dut(input logic [7:0] a, output logic [7:0] y);
  typedef b_t;
  typedef b_t [1:0] c_t;
  typedef logic [3:0] b_t;
  c_t x;
  assign x = a;
  assign y = x;
endmodule
