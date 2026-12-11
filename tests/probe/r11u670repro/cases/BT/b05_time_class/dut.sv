class C;
  time t;
  function int f();
    return $bits(t);
  endfunction
endclass
module top(output int o);
  assign o = 0;
endmodule
