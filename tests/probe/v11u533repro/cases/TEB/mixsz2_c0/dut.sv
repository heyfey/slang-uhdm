module top();
  function automatic int g(input int v); return v + 1; endfunction
  function automatic int f(input int v); return (v > 3) ? 4'd7 : 2; endfunction
  localparam A = f(5);
endmodule
