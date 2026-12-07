package p;
  import "DPI-C" function bit d(string re, bit dg, output int r);
  function int f(string re, bit dg = 0);
    int retval;
    bit s;
    s = d(re, dg, retval);
    return retval;
  endfunction
endpackage
interface ifc;
  function bit g(string e);
    return (p::f(e, 1) == 0);
  endfunction
endinterface
module top; ifc i(); endmodule
