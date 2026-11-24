module dut(output [31:0] q);
  function automatic int g(int n);
    if (n == 0) return 5;
    return g(n - 1);
  endfunction
  assign q = g(2);
endmodule
