module dut (input logic clk, input int x, output int y);
  function automatic int bump(int a, int k = 9);
    return a + k;
  endfunction
  always_ff @(posedge clk) y <= bump(x);
endmodule
