package p;
  parameter int W = 8;
endpackage
typedef logic [p::W-1:0] word_t;
module dut(input logic [7:0] a, output logic [7:0] b);
  initial begin : blk
    word_t w;
    w = a;
  end
  assign b = a;
endmodule
