module dut;
  function automatic bit f(int n);
    return !n;
  endfunction
  localparam bit L = f(1);
endmodule
