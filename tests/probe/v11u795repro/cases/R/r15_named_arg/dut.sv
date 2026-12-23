module top(output int o);
  function automatic int pick(int j, int k);
    if (k > j) return 7;
    return 5;
  endfunction
  assign o = pick(.k(2), .j(1));
endmodule
