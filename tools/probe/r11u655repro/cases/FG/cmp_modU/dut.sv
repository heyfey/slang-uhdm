module dut;
  function automatic bit f(int n);
    return n == 2;
  endfunction
  localparam L = f(1);
endmodule
