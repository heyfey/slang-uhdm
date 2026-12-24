module m;
  int vals[4];
  function automatic int f;
    int vals[$];
    int n;
    foreach (vals[i]) n += vals[i];
    return n;
  endfunction
  int r;
  initial r = f();
endmodule
module top;
  for (genvar k = 0; k < 3; k++) begin : g
    m u();
  end
endmodule
