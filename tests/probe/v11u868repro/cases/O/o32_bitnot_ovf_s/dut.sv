module top(output [7:0] y);
  assign y[3:0] = ~8'b00000000 + 8'b00000001;
endmodule
