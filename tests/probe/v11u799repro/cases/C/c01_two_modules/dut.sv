localparam A = 16;
localparam [A:0] MAP = 5;
module m1();
  parameter D = MAP;
endmodule
module m2();
  localparam E = MAP;
endmodule
module top();
  m1 a();
  m2 b();
endmodule
