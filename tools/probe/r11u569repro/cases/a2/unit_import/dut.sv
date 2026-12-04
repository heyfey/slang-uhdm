package p;
  parameter int W = 8;
endpackage
import p::*;
typedef logic [W-1:0] word_t;
module dut (output word_t o);
  assign o = '0;
endmodule
