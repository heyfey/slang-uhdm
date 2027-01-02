module top();
  localparam logic [1:0][3:0] A [1:0] = '{'{4'd1, 4'd2}, '{4'd3, 4'd4}};
  localparam X = A[1];
endmodule
