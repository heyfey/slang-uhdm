module top();
  function automatic int g(input int v); return v + 1; endfunction
  function automatic logic [3:0] f(input int v); return (v > 3) ? 'x : 4'd2; endfunction
  localparam A = f(5);
endmodule
