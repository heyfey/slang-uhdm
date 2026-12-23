package opk;
  typedef logic [3:0] nyb_t;
  function automatic nyb_t bump(nyb_t v); return v + 4'd1; endfunction
  function automatic nyb_t pass4(nyb_t w); return w; endfunction
endpackage
module dut import opk::*; (input nyb_t a, input logic c, output nyb_t y);
  assign y = pass4(bump(a) inside {4'd1, 4'd2});
endmodule
