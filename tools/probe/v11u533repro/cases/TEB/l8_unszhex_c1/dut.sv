module top();
  function automatic int g(input int v); return v + 1; endfunction
  function automatic logic [7:0] f(input int v); return (v > 3) ? 'hA : 'h3; endfunction
  localparam A = f(1);
endmodule
