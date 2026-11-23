package p;
  function automatic int f();
    logic [3:0][7:0] pk;
    return $bits(pk[1]);
  endfunction
endpackage
module top(output int o);
  always_comb o = p::f();
endmodule
