module top(output [3:0] ad, input [3:0] d, input en);
  bufif1 sw [3:0] (ad, d, en);
endmodule
