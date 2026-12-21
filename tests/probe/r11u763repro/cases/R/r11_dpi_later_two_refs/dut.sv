package p;
  function int rx(chandle preg, string str);
    return re_exec(preg, str);
  endfunction
  import "DPI-C" function int re_exec(chandle rexp, string str);
endpackage
module top;
  int k;
  initial k = p::rx(null, "a");
endmodule
