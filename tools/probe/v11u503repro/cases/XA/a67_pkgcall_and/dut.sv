package p;
  function automatic logic [7:0] g(logic [7:0] x); return x + 8'd1; endfunction
endpackage
module top(output logic [7:0] o);
  localparam logic [7:0] A = 8'd2;
  assign o = p::g(A) & 8'd1;
endmodule
