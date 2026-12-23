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
module top;
  for (genvar g = 0; g < 3; g++) begin : gl
    initial $display(up::im("a"), ap::k, g);
  end
endmodule
