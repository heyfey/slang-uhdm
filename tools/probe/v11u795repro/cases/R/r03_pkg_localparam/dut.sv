package pq;
  function automatic int pick(int k);
    if (k > 1) return 7;
    return 5;
  endfunction
  localparam int LP = pick(2);
endpackage
module top(output int o);
  assign o = pq::LP;
endmodule
