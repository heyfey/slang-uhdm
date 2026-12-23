module top;
  function automatic int f(int a = 1, int b = 2, int c = 3); return a + b + c; endfunction
  int r1, r2, r3, r4, r5, r6;
  initial begin
    r1 = f(, , 7);
    r2 = f(4, );
    r3 = f(4, , 6);
    r4 = f(, 5, );
    r5 = f();
    r6 = f(, ,);
  end
endmodule
