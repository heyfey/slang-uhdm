package p;
  import "DPI-C" function bit d(string re, bit dg, output logic [7:0] r);
  function int f(string re, bit dg = 0);
    logic [7:0] retval;
    bit s;
    s = d(re, dg, retval);
    return retval;
  endfunction
  function bit g(string e);
    return (f(e, 1) == 0);
  endfunction
endpackage
