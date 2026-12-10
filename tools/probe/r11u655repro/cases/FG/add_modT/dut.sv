module dut;
  function automatic int f(int n);
    return n + 5;
  endfunction
  localparam int L = f(1);
endmodule
