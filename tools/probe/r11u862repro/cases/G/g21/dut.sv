module sub(input [3:0] a, output [3:0] b);
wire [3:0] a;
reg [3:0] b;
always @* b = a;
endmodule
module top;
wire [3:0] x, y;
sub u(.a(x), .b(y));
endmodule
