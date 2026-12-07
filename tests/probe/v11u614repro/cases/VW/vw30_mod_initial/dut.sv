module top;
  function int f(bit [3:0] dg, logic [3:0] lg);
    return dg + lg;
  endfunction
  int y;
  initial y = f(17, 17);
endmodule
