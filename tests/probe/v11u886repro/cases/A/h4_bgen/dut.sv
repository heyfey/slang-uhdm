module top(input a, input [15:0] v, output y);
  parameter A = 4'hA;
  localparam [7:0] P = A;
  for (genvar i = 0; i < 2; i++) begin : g
    wire [P:0] w;
  end
  assign y = a;
endmodule
