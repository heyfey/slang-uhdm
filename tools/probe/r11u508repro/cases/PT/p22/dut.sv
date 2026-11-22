module top;
  localparam int a = 128;
  localparam int b = a + 1;
  enum bit [b-1:0] { e0, e1 } x;
endmodule
