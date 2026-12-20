module top;
  function automatic int f();
    int a[$][2];
    int k;
    foreach (a[i, j]) k += a[i][j];
    return k;
  endfunction
  int r;
  initial r = f();
endmodule
