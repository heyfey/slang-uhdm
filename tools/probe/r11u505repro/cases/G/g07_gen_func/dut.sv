`timescale 1ps/1fs
module top;
  if (1) begin : g
    function automatic time f();
      return 13ns;
    endfunction
    time v = f();
  end
endmodule
