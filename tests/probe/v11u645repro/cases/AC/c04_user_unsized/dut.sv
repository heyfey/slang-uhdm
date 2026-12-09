module top(input logic [3:0] b, output logic [3:0] o);
  localparam P = 2;
  let A = 1;
  function automatic logic [3:0] g(logic [3:0] x); return x; endfunction
  assign o = g(A + 1);
endmodule
