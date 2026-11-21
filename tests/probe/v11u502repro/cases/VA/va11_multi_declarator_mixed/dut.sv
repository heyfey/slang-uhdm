// v11u502 VA: one declaration with a scalar, a fixed array and a queue declarator in a paren-less function.
module top;
  function int f;
    int a, b [2], c [$];
    begin
      a = 1; b[1] = 2; c.push_back(3);
      f = a + b[1] + c[0];
    end
  endfunction
  int r;
  initial r = f();
endmodule
