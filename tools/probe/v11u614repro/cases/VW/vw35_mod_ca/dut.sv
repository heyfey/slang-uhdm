module top(output int y, output int z);
  function int f(bit [3:0] dg, logic [3:0] lg);
    return dg + lg;
  endfunction
  assign y = f(17, 17);
endmodule
