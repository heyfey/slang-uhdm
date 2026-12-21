package up;
  import "DPI-C" function bit cx(string re, output int exec_ret);
  function int rm(string re);
    int retval;
    bit success;
    success = cx(re, retval);
    return retval;
  endfunction
  class cl;
    function bit im(string e);
      return (rm(.re(e)) == 0);
    endfunction
  endclass
endpackage
package ap;
  import up::*;
  int k;
endpackage
module top;
  up::cl c;
  initial begin
    c = new;
    $display(c.im("a"), ap::k);
  end
endmodule
