module dut #(parameter K = 1, parameter P = 2)(input wire a, b, c, e, en, rst, input wire [3:0] d, input wire [1:0] i, output wire y, output wire [3:0] o);
  nand g(y, (b ^ c) ? (b & en) : ~e, {b, c} == 2'b10);
endmodule
