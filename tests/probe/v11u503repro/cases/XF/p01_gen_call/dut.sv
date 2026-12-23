module top(output logic [7:0] o);
  localparam logic [7:0] A = 8'd2;
  function automatic logic [7:0] g(logic [7:0] x); return x + 8'd1; endfunction
  if (1) begin : gb
    assign o = g(A) ^ 8'd1;
  end
endmodule
