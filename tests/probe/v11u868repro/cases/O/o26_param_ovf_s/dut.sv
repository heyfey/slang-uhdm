module top(output [7:0] y);
  localparam logic [7:0] P = 8'b11111111;
  assign y[3:0] = P + 8'b00000001;
endmodule
