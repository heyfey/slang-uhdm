module top(a, b, c, d, y, z);
  input signed [3:0] a;
  wire [3:0] a;
  input [3:0] b;
  wire signed [3:0] b;
  input signed [3:0] c;
  input d;
  output signed [4:0] y;
  reg [4:0] y;
  output [4:0] z;
  reg signed [4:0] z;
  always @* begin
    y = a + b;
    z = c - {3'b0, d};
  end
endmodule
