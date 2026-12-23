// v11u502 VI: a paren-less function whose local initialiser calls another function.
module top;
  function automatic int g(int v); return v * 2; endfunction
  function int f;
    int x = g(3);
    begin
      f = x + 1;
    end
  endfunction
  int r;
  initial r = f();
endmodule
