package p;
  class c;
    function int g(int a);
      int t;
      t = 0;
      return t;
    endfunction
    function int m(int x);
      return g(x);
    endfunction
  endclass
endpackage
module dut(output int y);
  assign y = 1;
endmodule
