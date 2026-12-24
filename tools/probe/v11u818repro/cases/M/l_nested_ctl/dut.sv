module top;
  int other [4];
  function automatic int f();
    int s = 0;
    begin
      int vals [3];
      foreach (vals[i]) s = s + vals[i];
    end
    return s;
  endfunction
  int r;
  initial r = f();
endmodule
