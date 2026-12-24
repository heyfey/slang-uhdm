module top;
  int vals [5];
  if (1) begin : g
  int vals [4];
  function automatic int f();
    int vals [3];
    int s = 0;
    foreach (vals[i]) s = s + vals[i];
    return s;
  endfunction
  end
  int r;
  initial r = g.f();
endmodule
