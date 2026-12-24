module top;
  typedef int at [4];
  at vals;
  function automatic int f();
    int vals [3];
    int s = 0;
    foreach (vals[i]) s = s + vals[i];
    return s;
  endfunction
  int r;
  initial r = f();
endmodule
