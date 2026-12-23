module top(output [15:0] o);
  parameter logic [7:0] P = 8'b1x0x;
  assign o = P;
endmodule
