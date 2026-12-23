// a $unit:: type in a cast
typedef logic [5:0] word_t;
module dut(input logic [7:0] a, output logic [5:0] z);
  assign z = $unit::word_t'(a);
endmodule
