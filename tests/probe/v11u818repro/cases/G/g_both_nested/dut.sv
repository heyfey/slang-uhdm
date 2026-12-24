module top;
  if (1) begin : g
  int vals [4];
  if (1) begin : h
  function automatic int f();
    int vals [3];
    int s = 0;
    foreach (vals[i]) s = s + vals[i];
    return s;
  endfunction
  end
  end
  int r;
  initial r = g.h.f();
endmodule
