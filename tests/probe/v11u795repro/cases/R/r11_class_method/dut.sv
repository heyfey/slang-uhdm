class cq;
  function int pick(int k);
    if (k > 1) return 7;
    return 5;
  endfunction
  function int use2();
    return pick(2);
  endfunction
endclass
module top(output int o);
  assign o = 1;
endmodule
