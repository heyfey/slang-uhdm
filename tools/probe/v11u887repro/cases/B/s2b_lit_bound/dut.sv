module top();
  function automatic int f(input int a); return a + 1; endfunction
  localparam p = 10;
  logic [p:0] cc;
endmodule
