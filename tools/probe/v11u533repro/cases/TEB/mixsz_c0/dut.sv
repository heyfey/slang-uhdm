module top();
  function automatic int g(input int v); return v + 1; endfunction
  function automatic int f(input int v); return (v > 3) ? 7 : 4'd2; endfunction
  localparam A = f(5);
endmodule
