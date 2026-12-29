module top(input a, output y, z);
  parameter d = 3;
  assign #(d) y = a, z = a;
endmodule
