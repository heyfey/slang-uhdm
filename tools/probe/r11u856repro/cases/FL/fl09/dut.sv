module top;
  function integer f(input integer a);
    f = 0;
    for (shortint i = 0; i < 3; i = i + 1) f = f + a;
  endfunction
  integer n;
  initial n = f(2);
endmodule
