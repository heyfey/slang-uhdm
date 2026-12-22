package p;
  function automatic int f();
    return 5;
  endfunction
endpackage
module top(output int o);
  assign o = p::f();
endmodule
