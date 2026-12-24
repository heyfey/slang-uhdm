package pk;
  int vals [4];
  function automatic int f();
    int vals [3];
    int s = 0;
    foreach (vals[i]) s = s + vals[i];
    return s;
  endfunction
endpackage
module top;
  int r;
  initial r = pk::f();
endmodule
