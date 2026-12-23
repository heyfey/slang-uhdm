`define FC(V) ff``(V)
module top(output int y);
  function automatic int ff(int a); return a; endfunction
  assign y = `FC(3) + 1;
endmodule
