module top;
  parameter N = 3;
  localparam int M = 2;
  reg [N + 'd4 : 0] v1;
  reg ['d4 + N : 0] v2;
  reg [M + 'b1 : 0] v3;
  reg [N + 1 : 0] v4;
endmodule
