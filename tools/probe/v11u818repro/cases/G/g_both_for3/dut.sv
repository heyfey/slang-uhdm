module top;
  for (genvar q = 0; q < 3; q++) begin : g
  int vals [4];
  function automatic int f();
    int vals [3];
    int s = 0;
    foreach (vals[i]) s = s + vals[i];
    return s;
  endfunction
  end
  int r;
  initial r = g[1].f();
endmodule
