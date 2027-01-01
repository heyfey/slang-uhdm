module top(inout [3:0] ad, input [3:0] d, input en, input enb);
  cmos sw [3:0] (ad, d, en, enb);
endmodule
