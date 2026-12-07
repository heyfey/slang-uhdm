module a (output logic [3:0] w); assign w = 4'h1; endmodule
module b (output logic [3:0] w); logic [3:0] w2; assign w2 = 4'h2; assign w = w2; endmodule
module top (output logic [3:0] x, y);
  a ia(.w(x)); b ib(.w(y));
endmodule
