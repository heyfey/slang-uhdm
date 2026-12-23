module top(output logic o);
  reg [7:0] m [2][3];
  initial begin
    foreach (m[i, j]) m[i][j] = 8'd1;
  end
  assign o = 1'b0;
endmodule
