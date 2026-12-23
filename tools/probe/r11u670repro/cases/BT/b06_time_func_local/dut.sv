module top(output int o);
  function automatic int f();
    time t;
    return $bits(t);
  endfunction
  assign o = f();
endmodule
