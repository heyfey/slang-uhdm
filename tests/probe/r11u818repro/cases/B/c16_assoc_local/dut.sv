module top;
  int vals[4];
  function automatic int f;
    int vals[string];
    int n;
    foreach (vals[i]) n += vals[i];
    return n;
  endfunction
  int r;
  initial r = f();
endmodule
