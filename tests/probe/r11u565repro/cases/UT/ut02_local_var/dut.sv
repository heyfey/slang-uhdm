// a $unit:: type on a module variable
typedef logic [5:0] word_t;
module dut(input logic [5:0] a, output logic [5:0] z);
  $unit::word_t v;
  assign v = a;
  assign z = v;
endmodule
