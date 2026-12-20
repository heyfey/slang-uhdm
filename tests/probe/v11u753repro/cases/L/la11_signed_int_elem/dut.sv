module top;
  function automatic int f();
    integer a[][$];
    return a.size();
  endfunction
  int r;
  initial r = f();
endmodule
