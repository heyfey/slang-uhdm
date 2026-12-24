module top;
  int vals[4];
  function automatic int f;
    int n;
    begin
      int vals[$];
      foreach (vals[i]) n += vals[i];
    end
    return n;
  endfunction
  int r;
  initial r = f();
endmodule
