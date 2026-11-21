// v11u502 VI: a non-ANSI function whose local initialiser reads the body-declared input.
module top;
  function int f;
    input int a;
    int x = a + 1;
    begin
      f = x;
    end
  endfunction
  int r;
  initial r = f(4);
endmodule
