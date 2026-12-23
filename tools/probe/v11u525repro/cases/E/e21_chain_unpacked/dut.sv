module dut(input logic [7:0] a, output logic [7:0] y);
  typedef logic [3:0] a_t;
  typedef a_t b_t;
  typedef b_t c_t;
  c_t x [2];
  assign x[0] = a[3:0]; assign x[1] = a[7:4];
  assign y = {x[1], x[0]};
endmodule
