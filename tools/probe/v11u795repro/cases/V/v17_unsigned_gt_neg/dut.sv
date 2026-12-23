module top(output int o);
  function automatic int pick(logic [7:0] k);
    if (k > -1) return 7;
    return 5;
  endfunction
  assign o = pick(3);
endmodule
