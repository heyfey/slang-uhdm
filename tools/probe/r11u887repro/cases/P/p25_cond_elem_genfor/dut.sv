module top();
  localparam T = 0;
  localparam Y = 10;
  localparam Z = 20;
  for (genvar i = 0; i < 3; i++) begin : g
    localparam int A [2:0] = T ? '{1, 2, 0} : '{Y + Z, 10, 0};
    localparam X = A[2];
  end
endmodule
