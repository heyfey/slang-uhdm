// a $unit:: parameter in a descending indexed part-select, base and width
parameter int K = 5;
parameter int W = 2;
module dut(input logic [7:0] a, output logic [1:0] z);
  always_comb z = a[$unit::K -: $unit::W];
endmodule
