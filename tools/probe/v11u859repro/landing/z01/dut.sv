module top;
  for (genvar i = 0; i < 2; i++) begin : g
    wire [7:0] a = 4'hA;
    wire [11:0] b = 8'o17;
    wire signed [7:0] c = 4'sd3;
    wire [15:0] d = 'h3;
  end
endmodule
