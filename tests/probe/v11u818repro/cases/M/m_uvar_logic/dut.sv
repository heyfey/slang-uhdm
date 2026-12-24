module top;
  logic [5:0] vals [2];
  function automatic int f();
    int vals [3];
    int s = 0;
    foreach (vals[i]) s = s + vals[i];
    return s;
  endfunction
  int r;
  initial r = f();
endmodule
