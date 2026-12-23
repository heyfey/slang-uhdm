module top(output int o);
  function automatic int pick(logic [3:0] k);
    if (k & 4'b0100) return 7;
    return 5;
  endfunction
  assign o = pick(5);
endmodule
