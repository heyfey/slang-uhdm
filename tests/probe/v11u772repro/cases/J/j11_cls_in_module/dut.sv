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
  import ap::*;
  class lc;
    function bit go();
      return up::im("x");
    endfunction
  endclass
  lc c;
  initial begin
    c = new;
    $display(c.go(), k);
  end
endmodule
