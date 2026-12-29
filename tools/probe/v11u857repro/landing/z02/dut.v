module top(input [3:0] a, output [3:0] y, output z);
  logic [3:0] t;
  bit [1:0] u;
  logic s;
  assign t = a;
  assign u = a[1:0];
  assign s = ^a;
  assign y = t ^ {2'b0, u};
  assign z = s;
endmodule
