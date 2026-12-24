module top;
  int vals[4];
  if (1) begin : g
    function automatic int f;
      int vals[$];
      int n;
      foreach (vals[i]) n += vals[i];
      return n;
    endfunction
    int r;
    initial r = f();
  end
endmodule
