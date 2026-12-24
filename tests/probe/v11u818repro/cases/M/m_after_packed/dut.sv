module top;
  function automatic int f();
    int vals [3];
    int s = 0;
    foreach (vals[i]) s = s + vals[i];
    return s;
  endfunction
  logic [5:0] vals;
  int r;
  initial r = f();
endmodule
