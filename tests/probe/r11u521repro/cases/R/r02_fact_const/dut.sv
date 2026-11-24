module dut(output [31:0] q);
  function automatic [31:0] fact(input [31:0] n);
    if (n <= 1) fact = 1;
    else fact = n * fact(n - 1);
  endfunction
  assign q = fact(4);
endmodule
