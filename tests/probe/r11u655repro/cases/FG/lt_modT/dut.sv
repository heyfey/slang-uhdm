module dut;
  function automatic logic f(int n);
    return n < 2;
  endfunction
  localparam logic L = f(1);
endmodule
