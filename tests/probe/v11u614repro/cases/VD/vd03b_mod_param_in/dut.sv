module top;
  parameter int P = 5;
  typedef int i_t;
  function void g(input i_t k = P); endfunction
endmodule
