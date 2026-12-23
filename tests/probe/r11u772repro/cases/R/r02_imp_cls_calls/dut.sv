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
  class base;
    function bit m(string s);
      return im(s);
    endfunction
  endclass
endpackage
package ap;
  import up::*;
  class der extends base;
    function bit n();
      return im("a");
    endfunction
  endclass
endpackage
module top;
  ap::der d;
  initial begin
    d = new;
    $display(d.n());
  end
endmodule
