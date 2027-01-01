module sub(output [3:0] ad, input [3:0] d, input [3:0] bd);
  wire [1:0] w;
  bufif0 sw [3:0] (ad, {w, d[1:0]}, bd);
endmodule
module dut_top(output [3:0] ad, input [3:0] d, input [3:0] bd);
  sub test(ad, d, bd);
endmodule
