module top #(parameter int P = 2) (output int o);
  function automatic int pick(int k);
    if (k > 1) return 7;
    return 5;
  endfunction
  assign o = pick(P);
endmodule
