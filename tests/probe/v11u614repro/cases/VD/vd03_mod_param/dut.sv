module top;
  parameter int P = 5;
  typedef int i_t;
  function void g(i_t k = P); endfunction
endmodule
