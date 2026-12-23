module top;
  function int f(bit [3:0] dg, logic [3:0] lg);
    return dg + lg;
  endfunction
  localparam int Q = f(17, 17);
  int y = Q;
endmodule
