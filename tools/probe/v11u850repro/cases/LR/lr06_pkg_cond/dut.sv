package pk;
  function automatic logic [7:0] f(logic [7:0] x); return x; endfunction
endpackage
module top (input logic [7:0] a, output logic [7:0] y);
  assign y = pk::f(1 ? 2 : 3);
endmodule
