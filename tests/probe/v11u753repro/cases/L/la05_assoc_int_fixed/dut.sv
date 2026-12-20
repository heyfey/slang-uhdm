module top;
  function automatic int f();
    int a[int][2];
    a[5][1] = 3;
    return a.size();
  endfunction
  int r;
  initial r = f();
endmodule
