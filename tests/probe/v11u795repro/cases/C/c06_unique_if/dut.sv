module top(output int o);
  function automatic int pick(int k);
    unique if (k == 1) return 7;
    else if (k == 2) return 8;
    else return 5;
  endfunction
  assign o = pick(2);
endmodule
