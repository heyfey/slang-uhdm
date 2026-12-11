module dut #(parameter K = 1, parameter P = 2)(input wire a, b, c, e, en, rst, input wire [3:0] d, input wire [1:0] i, output wire y, output wire [3:0] o);
  and g[1:0](o[1:0], d[1:0] & d[3:2], {b, c});
endmodule
