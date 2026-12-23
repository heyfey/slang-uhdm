module dut(output int y);
  function int f(int a);
    int t;
    t = 0;
    if (a > 1) t = 3;
    return t;
  endfunction
  class c;
    function int m(int x);
      return f(x);
    endfunction
  endclass
  assign y = 1;
endmodule
