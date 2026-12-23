module top;
  function automatic int f(int a = 1, int b = 2, int c = 3); return a + b + c; endfunction
  int r;
  initial begin
    r = f(1, , 3);
    $display(r, , r);
  end
endmodule
