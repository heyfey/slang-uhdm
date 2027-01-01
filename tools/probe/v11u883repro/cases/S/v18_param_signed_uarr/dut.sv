module t(input logic [7:0] a, output logic [7:0] y);
  localparam logic signed [7:0] P [2] = '{-1, 2};
  assign y = P[0];
endmodule
