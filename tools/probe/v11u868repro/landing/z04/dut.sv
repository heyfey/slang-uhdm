module top(output logic [7:0] y, output logic [3:0] w);
  localparam A = 3;
  assign y[3:0] = 4'd2 + 4'd5;
  assign y[7:4] = A << 1;
  assign w[0] = 1'b1 & 1'b0;
  assign w[3:1] = 3'd7 - 3'd2;
endmodule
