module top;
  int vals [4];
  function automatic int f();
    int vals [$];
    int s = 0;
    foreach (vals[i]) s = s + vals[i];
    return s;
  endfunction
  int r;
  initial r = f();
endmodule
