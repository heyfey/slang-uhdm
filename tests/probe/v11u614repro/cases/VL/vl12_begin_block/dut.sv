package p;
  import "DPI-C" function bit d(string re, bit dg, output int r);
  function int f(string re, bit dg = 0);
    int retval;
    bit s;
    begin
      s = d(re, dg, retval);
    end
    return retval;
  endfunction
  function bit g(string e);
    return (f(e, 1) == 0);
  endfunction
endpackage
