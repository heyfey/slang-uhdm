module sub(input [31:0] i);
endmodule
module top(input [31:0] sel);
  parameter A = 3;
  parameter B = 5;
  function automatic int f(int x); return x + 1; endfunction
  localparam L0 = 1 + 2;
  localparam L1 = A + 1;
  localparam L2 = A + B;
  localparam L3 = -A;
  localparam L4 = A > 1 ? 4 : 5;
  localparam L5 = {A[1:0], 2'b01};
  localparam L6 = {2{2'b10}};
  localparam L7 = A << 2;
  localparam L8 = A == 3;
  localparam L9 = $clog2(A);
  localparam L10 = $bits(A);
  localparam L11 = $signed(A);
  localparam L12 = $countones(A);
  localparam L13 = f(A);
  localparam L14 = A[1:0];
  localparam L15 = int'(A);
  localparam L16 = A;
endmodule
