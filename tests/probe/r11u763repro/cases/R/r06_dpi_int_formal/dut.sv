package p;
  import "DPI-C" function int re_exec(chandle rexp, int n, bit deglob);
  function int rx(chandle preg, int k);
    return re_exec(preg, k, .deglob(0));
  endfunction
endpackage
module top;
endmodule
