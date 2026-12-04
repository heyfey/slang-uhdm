// a $unit:: parameter as a size cast width
parameter int K = 4;
module dut(input logic [7:0] a, output logic [7:0] z);
  assign z = ($unit::K)'(a);
endmodule
