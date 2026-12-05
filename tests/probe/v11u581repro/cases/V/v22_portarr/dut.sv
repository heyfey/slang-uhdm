package p;
  parameter int W = 8;
endpackage
typedef logic [p::W-1:0] word_t;
module dut(input word_t [1:0] a, output logic [7:0] b);
  assign b = a[0];
endmodule
