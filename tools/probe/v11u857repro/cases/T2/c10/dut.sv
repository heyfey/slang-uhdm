module top(input a, output y);
  parameter d = 3;
  assign #(4'd5) y = a;
endmodule
