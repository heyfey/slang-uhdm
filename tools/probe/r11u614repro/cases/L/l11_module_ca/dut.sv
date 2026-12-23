import "DPI-C" function bit d(string re, bit dg, output int r);
module top(output int y);
  function int f(string re, bit dg = 0);
    int retval;
    bit s;
    s = d(re, dg, retval);
    return retval;
  endfunction
  assign y = f("a", 1);
endmodule
