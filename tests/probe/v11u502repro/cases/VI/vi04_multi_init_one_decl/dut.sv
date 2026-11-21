// v11u502 VI: several initialisers in one declaration, one declarator left plain.
module top;
  function int f;
    int a = 1, b = 2, c, d = 4;
    begin
      c = a + b;
      f = c + d;
    end
  endfunction
  int r;
  initial r = f();
endmodule
