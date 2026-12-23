// a $unit:: parameter as an indexed part-select base and width
parameter int K = 2;
module dut(input logic [7:0] a, output logic [1:0] z, output logic [1:0] y);
  assign z = a[$unit::K +: 2];
  assign y = a[4 +: $unit::K];
endmodule
