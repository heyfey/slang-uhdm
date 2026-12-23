module dut(input logic [2:0] sel, output int o);
  function automatic int unsigned eb(input logic [2:0] fmt); return fmt[0] ? 11 : 8; endfunction
  assign o = eb(sel) + 1;
endmodule
