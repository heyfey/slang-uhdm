package up;
  function bit cx(string re, output int exec_ret);
    exec_ret = 1;
    return 1;
  endfunction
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
module top;
  initial $display(up::im("a"), ap::k);
endmodule
