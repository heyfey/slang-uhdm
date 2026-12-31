module top(input [10:0] v, output reg o);
  parameter [3:0] P = 8;
  initial if (P != 8) o = 1;
endmodule
