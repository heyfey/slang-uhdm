module top(output logic [7:0] o);
  localparam logic [7:0] A = 8'd2;
  function automatic logic [7:0] g(logic [7:0] x); return x + 8'd1; endfunction
  localparam logic [7:0] P = g(A) ^ 8'd1;
  assign o = P;
endmodule
