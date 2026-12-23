module top(output logic o);
  function automatic int fw(int x); return x; endfunction
  localparam bit [1:-fw(1)] P = 3'b101;
  assign o = P[0];
endmodule
