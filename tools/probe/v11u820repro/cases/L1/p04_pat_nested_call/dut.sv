package pu;
  function automatic int h(int x);
    return (x == 1) ? 1 : 2;
  endfunction
  function automatic int g(int a [2]);
    return h(a[1]);
  endfunction
endpackage
module top (output int o);
  import pu::*;
  assign o = g('{0, 1});
endmodule
