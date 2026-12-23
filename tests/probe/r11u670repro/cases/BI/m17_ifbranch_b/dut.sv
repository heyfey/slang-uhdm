package p;
  function automatic int f(); return 3; endfunction
  parameter int K = 4;
endpackage
module top(input logic clk, input logic en);
  int x;
  always_ff @(posedge clk) begin
    if (en) begin
      import p::*;
      x <= K;
    end
  end
endmodule
