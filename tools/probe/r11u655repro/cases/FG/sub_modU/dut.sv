module dut;
  function automatic int f(int n);
    return n - 5;
  endfunction
  localparam L = f(1);
endmodule
