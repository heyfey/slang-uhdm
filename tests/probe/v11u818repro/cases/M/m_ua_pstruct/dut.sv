module top;
  typedef struct packed {logic a; logic [2:0] b;} st;
  st vals [2];
  function automatic int f();
    int vals [3];
    int s = 0;
    foreach (vals[i]) s = s + vals[i];
    return s;
  endfunction
  int r;
  initial r = f();
endmodule
