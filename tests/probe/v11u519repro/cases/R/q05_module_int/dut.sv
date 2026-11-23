module dut(output int o);
  function automatic int g();
    return 5;
  endfunction
  function automatic int h();
    return g();
  endfunction
  assign o = h();
endmodule
