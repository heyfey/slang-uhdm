package up;
  import "DPI-C" function bit cx(string re, output int exec_ret);
  function int rm(string re);
    int retval;
    bit success;
    success = cx(re, retval);
    return retval;
  endfunction
  function bit im(string e);
    return (rm(.re(e)) == 0);
  endfunction
endpackage
interface ifc;
  import up::*;
  int k;
endinterface
module top;
  ifc i();
  initial $display(up::im("a"), i.k);
endmodule
