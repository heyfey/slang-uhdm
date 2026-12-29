module top(input a, output [2:0] y);
  parameter d = 3;
  genvar i;
  for (i = 0; i < 3; i = i + 1) begin : g
    assign #(d) y[i] = a;
  end
endmodule
