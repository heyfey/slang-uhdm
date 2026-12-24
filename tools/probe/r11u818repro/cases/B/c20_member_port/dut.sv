module m(input int vals[4]);
  function automatic int f;
    int vals[$];
    int n;
    foreach (vals[i]) n += vals[i];
    return n;
  endfunction
  int r;
  initial r = f();
endmodule
module top;
  int a[4];
  m u(.vals(a));
endmodule
