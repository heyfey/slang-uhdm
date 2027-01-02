module top();
  localparam T = 0;
  localparam Y = 3;
  localparam logic [7:0] A [1:0] = T ? '{8'd5, 8'd6} : '{Y + 1, 8'd2};
  localparam X = A[1];
  localparam logic [1:0][3:0] B [1:0] = '{'{4'd1, 4'd2}, '{4'd3, 4'd4}};
  localparam Z = B[0];
endmodule
