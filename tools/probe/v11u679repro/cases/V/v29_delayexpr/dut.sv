module dut #(parameter K = 1, parameter P = 2)(input wire a, b, c, e, en, rst, input wire [3:0] d, input wire [1:0] i, output wire y, output wire [3:0] o);
  and #(P + 1) g(y, a & b, c);
endmodule
