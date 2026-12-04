// a $unit:: parameter as a bit-select index
parameter int K = 3;
module dut(input logic [7:0] a, output logic z);
  assign z = a[$unit::K];
endmodule
