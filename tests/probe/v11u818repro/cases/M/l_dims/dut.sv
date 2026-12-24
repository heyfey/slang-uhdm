module top;
  int vals [4];
  function automatic int f();
    int vals [2][2];
    int s = 0;
    foreach (vals[i, j]) s = s + vals[i][j];
    return s;
  endfunction
  int r;
  initial r = f();
endmodule
