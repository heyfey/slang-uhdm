module top(output int o);
  function int fs();
    static int la [1:-1] = '{1, 2, 3};
    return la[0];
  endfunction
  assign o = fs();
endmodule
