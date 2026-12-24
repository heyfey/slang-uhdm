module top;
  if (1) begin : g
    int vals[4];
  end
  function automatic int f;
    int vals[$];
    int n;
    foreach (vals[i]) n += vals[i];
    return n;
  endfunction
  int r;
  initial r = f();
endmodule
