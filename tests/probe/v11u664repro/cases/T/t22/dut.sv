module dut(output reg [3:0] o = 4'h5, input logic i);
  always @(i) o = i;
endmodule
