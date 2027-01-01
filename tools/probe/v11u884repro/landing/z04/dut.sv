// landing 884 z04: references through indexed generate blocks and instance arrays, casts to a typedef, a signed child
typedef logic [7:0] byte_t;
module child #(parameter signed [3:0] K = -4'sd1) (input signed [7:0] i, output signed [7:0] o);
  assign o = i + K;
endmodule
module dut (input [7:0] a, output [7:0] y, output [7:0] z, output [3:0] c);
  genvar g;
  for (g = 0; g < 4; g = g + 1) begin : row
    wire [7:0] t = a + g;
  end
  wire [7:0] s;
  child ch [1:0] (.i(a), .o(s));
  assign y = row[2].t ^ row[0].t;
  assign z = byte_t'(a + 1) + $signed(8'd3) + $unsigned(-8'sd2);
  assign c = row[3].t[3:0];
endmodule
