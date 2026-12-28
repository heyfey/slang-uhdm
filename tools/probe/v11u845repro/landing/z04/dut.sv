module y04 #(parameter integer P = 4, parameter integer Q = (P == 4) ? P - 4 : P + 4);
  function automatic integer inc(input integer v); inc = v + 1; endfunction
  function automatic integer dbl(input integer v); dbl = v * 2; endfunction
  localparam integer A = (Q > 0) ? Q - 1 : Q - 0;
  localparam integer B = dbl(inc(P));
  localparam integer C = inc(dbl(inc(1)));
  wire [B-1:0] w;
  wire [7:0] x = dbl(inc(P));
  integer i;
  initial i = (P > 2) ? P - 4 : P;
endmodule
