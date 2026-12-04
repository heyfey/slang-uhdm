module top;
  function automatic int f1(int a = 1); return a; endfunction
  function automatic int f3(int a = 1, int b = 2, int c = 3); return a + b + c; endfunction
  int r, s;
  initial begin
    r = f3(,);
    s = f3(, 1, 2);
  end
endmodule
