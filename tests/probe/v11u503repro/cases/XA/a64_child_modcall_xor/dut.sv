module child #(parameter logic [7:0] A = 8'd0) (output logic [7:0] o);
  function automatic logic [7:0] g(logic [7:0] x); return x + 8'd1; endfunction
  assign o = g(A) ^ 8'd1;
endmodule
module top(output logic [7:0] o);
  child #(.A(8'd2)) c(.o(o));
endmodule
