package pu;
  function automatic int g(int a [2]);
    return (a[0] == 0) ? 1 : a[1];
  endfunction
endpackage
module top (output int o);
  import pu::*;
  assign o = g('{0, 1});
endmodule
