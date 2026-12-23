`timescale 1ps/1fs
interface ifc;
  time v;
  function automatic time f();
    return 13ns;
  endfunction
  initial v = 19ns;
endinterface
module top;
  ifc i();
endmodule
