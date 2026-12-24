module top;
  function automatic int f;
    int vals[$];
    int n;
    foreach (vals[i]) n += vals[i];
    return n;
  endfunction
  int vals[4];
  int r;
  initial r = f();
endmodule
