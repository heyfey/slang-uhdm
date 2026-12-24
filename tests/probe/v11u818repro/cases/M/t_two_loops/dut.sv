module top;
  int vals [4];
  function automatic int f();
    int vals [3];
    int s = 0;
    foreach (vals[i]) s = s + vals[i];
    foreach (vals[j]) s = s - vals[j];
    return s;
  endfunction
  int r;
  initial r = f();
endmodule
