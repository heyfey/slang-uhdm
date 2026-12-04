// a $unit:: parameter read in a continuous assignment (pass 560 US/us03)
localparam int UNIT_K = 3;
module dut(input logic [5:0] a, output logic [5:0] z);
  assign z = a + $unit::UNIT_K;
endmodule
