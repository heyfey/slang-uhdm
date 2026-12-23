package up;
  import "DPI-C" function bit cx(string re, string str, bit deglob, output int exec_ret);
  function int rm(string re, string str, bit deglob = 0);
    int retval;
    bit success;
    success = cx(re, str, deglob, retval);
    return retval;
  endfunction
  class comp;
    function int m(string s);
      return rm(s, "x");
    endfunction
  endclass
endpackage
package ap;
  import up::*;
  class mycomp extends comp;
    function int n();
      return rm("a", "b");
    endfunction
  endclass
endpackage
module top;
  ap::mycomp c;
  initial begin
    c = new;
    $display(c.n());
  end
endmodule
