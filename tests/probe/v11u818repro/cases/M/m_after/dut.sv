module top;
  function automatic int f();
    int vals [3];
    int s = 0;
    foreach (vals[i]) s = s + vals[i];
    return s;
  endfunction
  int vals [4];
  int r;
  initial r = f();
endmodule
