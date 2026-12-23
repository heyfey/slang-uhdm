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
package ap;
  import up::*;
  int k;
endpackage
package bp;
  import up::*;
  int j;
endpackage
module top;
  initial $display(up::im("a"), ap::k, bp::j);
endmodule
