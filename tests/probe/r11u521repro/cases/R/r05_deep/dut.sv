module dut(output [31:0] q);
  function automatic [31:0] cnt(input [31:0] n);
    if (n == 0) cnt = 0;
    else cnt = 1 + cnt(n - 1);
  endfunction
  assign q = cnt(40);
endmodule
