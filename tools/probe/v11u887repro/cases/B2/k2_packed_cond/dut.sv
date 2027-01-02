module top();
  localparam T = 0;
  localparam logic [1:0][3:0] A [1:0] = T ? '{'{4'd5, 4'd6}, '{4'd7, 4'd8}} : '{'{4'd1, 4'd2}, '{4'd3, 4'd4}};
  localparam X = A[1];
endmodule
