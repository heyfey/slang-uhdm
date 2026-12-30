package p;
  function automatic int f(int v);
    return $my_f(v) + 1;
  endfunction
endpackage
module top;
  int x;
  initial x = p::f(2);
endmodule
