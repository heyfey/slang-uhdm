module top;
  class B;
    int r;
    function new(int a = 0); r = a; endfunction
  endclass
  class D extends B;
    int x, y;
    function new();
      super.new(5);
      if (r > 0) x = r;
      for (int i = 0; i < 2; i++) y += i;
    endfunction
  endclass
  D o;
  initial o = new;
endmodule
