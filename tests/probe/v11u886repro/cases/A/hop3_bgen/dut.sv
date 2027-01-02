module top(input a, input [15:0] v, output y);
  parameter A = 1'b1;
  localparam B = A;
  localparam C = B;
  localparam [3:0] P = C;
  for (genvar i = 0; i < 2; i++) begin : g
    wire [P:0] w;
  end
  assign y = a;
endmodule
