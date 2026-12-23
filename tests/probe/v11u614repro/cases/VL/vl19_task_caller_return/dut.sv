package p;
  import "DPI-C" function bit d(string re, bit dg, output int r);
  function int f(string re, bit dg = 0);
    int retval;
    bit s;
    s = d(re, dg, retval);
    return retval;
  endfunction
  task automatic t(string e, output bit o);
    o = (f(e, 1) == 0);
  endtask
endpackage
