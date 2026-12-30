module top;
  function int f(int v);
    return $my_f(v);
  endfunction
  int x;
  initial x = f(3);
endmodule
