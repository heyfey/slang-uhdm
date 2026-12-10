module dut;
  function automatic bit f(int n);
    return n == 2;
  endfunction
  localparam bit L = f(1);
endmodule
