package p;
  function automatic int g(input int x);
    return x + 1;
  endfunction
  function automatic int h(input int x);
    return g(x * 2);
  endfunction
endpackage
module dut(output int o);
  assign o = p::h(3);
endmodule
