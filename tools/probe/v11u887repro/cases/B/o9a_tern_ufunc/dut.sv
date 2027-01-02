module top();
  function integer log2(input integer v); log2 = v > 1 ? 9 : 1; endfunction
  parameter n = 4;
  parameter nb = n == 1 ? 1 : log2(n);
endmodule
