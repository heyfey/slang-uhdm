// a $unit:: parameter reference
localparam int UNIT_K = 3;
module dut(input logic [5:0] a, output logic [5:0] z);
  assign z = a + $unit::UNIT_K;
endmodule
