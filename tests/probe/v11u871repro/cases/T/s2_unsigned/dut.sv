module top;
  parameter Z = 1;
  parameter logic [7:0] X = 8'd3;
  parameter A = Z ? X : 7;
endmodule
