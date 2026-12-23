module top;
  function automatic int f();
    int a[int][string][byte];
    return a.size();
  endfunction
  int r;
  initial r = f();
endmodule
