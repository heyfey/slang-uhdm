package up;
  import "DPI-C" function bit cx(string re, output int exec_ret);
  function int rm(string re);
    int retval;
    bit success;
    success = cx(re, retval);
    return retval;
  endfunction
endpackage
module top;
  initial $display(up::rm("a"));
endmodule
