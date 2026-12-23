`define ARGS , q
`define NOTHING
module top;
  function automatic int f(int a = 1, int b = 2); return a + b; endfunction
  int q, r;
  initial begin
    $display(`ARGS);
    r = f(`NOTHING, 4);
    $display(`NOTHING , r);
  end
endmodule
