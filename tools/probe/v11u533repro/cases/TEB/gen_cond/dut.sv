module top();
  function automatic int f(input int v); return (v > 3) ? 1 : 0; endfunction
  localparam N = 5;
  if (f(N)) begin : g
    wire w;
  end else begin : h
    wire u;
  end
endmodule
