// bare control of ut02_local_var
typedef logic [5:0] word_t;
module dut(input logic [5:0] a, output logic [5:0] z);
  word_t v;
  assign v = a;
  assign z = v;
endmodule
