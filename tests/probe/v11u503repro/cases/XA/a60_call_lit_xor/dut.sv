module top(output logic [7:0] o);
  function automatic logic [7:0] g(logic [7:0] x); return x + 8'd1; endfunction
  assign o = g(8'd2) ^ 8'd1;
endmodule
