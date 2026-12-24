module top;
  int vals [4];
  function automatic int f();
    int vals [3];
    int s = 0;
    foreach (vals[i]) s = s + vals[i];
    return s;
  endfunction
  function automatic int h();
    byte vals [2];
    int s = 0;
    foreach (vals[j]) s = s + vals[j];
    return s;
  endfunction
  int r;
  initial r = f() + h();
endmodule
