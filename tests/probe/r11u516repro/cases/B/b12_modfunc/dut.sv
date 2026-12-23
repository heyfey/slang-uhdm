module top(output int o);
  logic [3:0][7:0] pk;
  function automatic int f();
    return $bits(pk[1]);
  endfunction
  always_comb o = f();
endmodule
