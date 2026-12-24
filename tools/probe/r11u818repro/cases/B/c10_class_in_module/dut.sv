module top;
  int vals[4];
  class C;
    function int f;
      int vals[$];
      int n;
      foreach (vals[i]) n += vals[i];
      return n;
    endfunction
  endclass
  C c;
  int r;
  initial begin c = new; r = c.f(); end
endmodule
