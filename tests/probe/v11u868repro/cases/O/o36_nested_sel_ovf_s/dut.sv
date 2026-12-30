module top(output [7:0] y);
  assign y[3:0] = (8'b11111111 + 8'b00000001) - 8'b00000001;
endmodule
