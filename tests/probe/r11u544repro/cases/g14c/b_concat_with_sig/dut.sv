module dut #(parameter EXT = 1) (input a, input [1:0] b, output [3:0] y);
  assign y = {a, |EXT, b};
endmodule
