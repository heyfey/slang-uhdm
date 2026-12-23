module top(output logic [7:0] o);
  localparam logic [7:0] L [3] = '{8'd1, 8'd2, 8'd3};
  function automatic logic [7:0] g(logic [7:0] x); return x + 8'd1; endfunction
  assign o = g(L[1]) ^ 8'd1;
endmodule
