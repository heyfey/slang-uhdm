package up;
  import "DPI-C" function bit cx(string re, output int exec_ret);
  function int rm(string re);
    int retval;
    bit success;
    success = cx(re, retval);
    return retval;
  endfunction
endpackage
package ap;
  import up::*;
  function int g();
    return rm("a");
  endfunction
endpackage
module top;
  initial $display(ap::g());
endmodule
