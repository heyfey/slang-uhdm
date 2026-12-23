module top;
  function automatic int f();
    int a[int][int];
    return a.size();
  endfunction
  int r;
  initial r = f();
endmodule
