module sub(input [31:0] i);
endmodule
module top(input [31:0] sel);
  parameter A = 3;
  parameter B = 5;
  function automatic int f(int x); return x + 1; endfunction
  if (1 + 2) begin : g0 wire x; end
  if (A + 1) begin : g1 wire x; end
  if (A + B) begin : g2 wire x; end
  if (-A) begin : g3 wire x; end
  if (A > 1 ? 4 : 5) begin : g4 wire x; end
  if ({A[1:0], 2'b01}) begin : g5 wire x; end
  if ({2{2'b10}}) begin : g6 wire x; end
  if (A << 2) begin : g7 wire x; end
  if (A == 3) begin : g8 wire x; end
  if ($clog2(A)) begin : g9 wire x; end
  if ($bits(A)) begin : g10 wire x; end
  if ($signed(A)) begin : g11 wire x; end
  if ($countones(A)) begin : g12 wire x; end
  if (f(A)) begin : g13 wire x; end
  if (A[1:0]) begin : g14 wire x; end
  if (int'(A)) begin : g15 wire x; end
  if (A) begin : g16 wire x; end
endmodule
