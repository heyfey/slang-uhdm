module top(output reg o);
  parameter p = 1'b0;
  always @* if (p == 12.12) o = 1; else o = 0;
endmodule
