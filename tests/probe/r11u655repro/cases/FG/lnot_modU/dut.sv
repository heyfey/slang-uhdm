module dut;
  function automatic bit f(int n);
    return !n;
  endfunction
  localparam L = f(1);
endmodule
