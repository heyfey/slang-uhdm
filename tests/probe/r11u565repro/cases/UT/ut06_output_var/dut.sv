// a $unit:: type on an output logic port with explicit var
typedef logic [5:0] word_t;
module dut(input logic [5:0] a, output var $unit::word_t z);
  assign z = a;
endmodule
