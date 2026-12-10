module dut;
  function automatic int f(int n);
    return n > 1 ? 5 : 6;
  endfunction
  localparam L = f(1);
endmodule
