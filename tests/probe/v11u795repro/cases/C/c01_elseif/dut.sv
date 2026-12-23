module top(output int o);
  function automatic int pick(int k);
    if (k > 3) return 40;
    else if (k > 1) return 20;
    else return 10;
  endfunction
  assign o = pick(2);
endmodule
