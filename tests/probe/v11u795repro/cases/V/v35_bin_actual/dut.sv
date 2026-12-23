module top(output int o);
  function automatic int pick(logic [3:0] k);
    if (k > 1) return 7;
    return 5;
  endfunction
  assign o = pick(4'b0010);
endmodule
