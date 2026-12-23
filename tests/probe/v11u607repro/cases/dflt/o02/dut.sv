module top(input logic clk, input int i, output int y);
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  always_ff @(posedge clk) y <= g(i);
endmodule
