// a $unit:: type on an input port
typedef logic [5:0] word_t;
module dut(input $unit::word_t a, output logic [5:0] z);
  assign z = a;
endmodule
