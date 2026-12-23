module top;
  logic clk, a;
  function automatic int f(int x = 1, int y = 2); return x + y; endfunction
  int r;
  always @(posedge clk) begin
    assert (a) else $display(, a);
    r <= f(, r);
  end
endmodule
