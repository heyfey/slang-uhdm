module m();
  parameter T = 0;
  localparam Y = 10;
  localparam Z = 20;
  localparam int A [2:0] = T ? '{1, 2, 0} : '{Y + Z, 10, 0};
  localparam X = A[2];
endmodule

module top();
  m u();
  m #(.T(1)) v();
endmodule
