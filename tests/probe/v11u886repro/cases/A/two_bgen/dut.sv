module top(input a, input [15:0] v, output y);
  parameter A = 2'b10;
  localparam [3:0] B = A;
  localparam [7:0] P = B;
  for (genvar i = 0; i < 2; i++) begin : g
    wire [P:0] w;
  end
  assign y = a;
endmodule
