module top;
  function bit f(bit [3:0] dg, logic [3:0] lg);
    return dg == lg;
  endfunction
  if (f(17, 17)) begin : g1
    int z;
  end
endmodule
