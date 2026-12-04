module top;
  function automatic int f(int a = 1, int b = 2); return a + b; endfunction
  function automatic int g(int a = 10, int b = 20); return a - b; endfunction
  int r, s, t;
  initial begin
    r = 1 + f(, g(, 1));
    if (f(, 2) > 3) s = g(, f(, 0));
    for (int i = 0; i < f(, 1); i++) t += i;
    case (f(, 4)) 5: t = 0; default: t = 1; endcase
    $display(f(, 3));
  end
endmodule
