module top(output int o);
  localparam logic [7:0] A = 8'd2;
  function automatic int g(int x); return x + 1; endfunction
  assign o = g(A) ^ 1;
endmodule
