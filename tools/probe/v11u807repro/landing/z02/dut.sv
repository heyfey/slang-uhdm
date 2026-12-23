module y02(input logic [3:0] i, output logic [7:0] a, b, c, d);
  localparam logic [3:0] K = 4'b1100;
  wire [7:0] w = 4'b1111 + 4'b0001;
  assign a = K + 4'b0100;
  assign b = 3'o7 * 3'o2 + i;
  assign c = 8'hff + 8'h01;
  always_comb d = 4'b1111 + 4'b0001 + w;
endmodule
