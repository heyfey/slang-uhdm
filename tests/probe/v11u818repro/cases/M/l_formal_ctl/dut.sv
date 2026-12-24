module top;
  int other [4];
  function automatic int f(input int vals [3]);
    int s = 0;
    foreach (vals[i]) s = s + vals[i];
    return s;
  endfunction
  int r;
  int a [3];
  initial r = f(a);
endmodule
