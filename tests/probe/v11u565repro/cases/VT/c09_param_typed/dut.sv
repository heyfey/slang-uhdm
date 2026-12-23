// a parameter typed $unit::T and a cast
typedef logic [3:0] w_t;
module dut(input logic [7:0] a, output logic [3:0] z, output logic [3:0] y);
  parameter $unit::w_t P = 4'h5;
  assign z = P;
  assign y = $unit::w_t'(a);
endmodule
