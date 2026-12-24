package p;
  function automatic int g(int a [2]);
    return a[1];
  endfunction
endpackage
module top (output int o);
  import p::*;
  assign o = g('{0, 1});
endmodule
