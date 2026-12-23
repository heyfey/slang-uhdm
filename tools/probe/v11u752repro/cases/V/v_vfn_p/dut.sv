package pk;
  function automatic logic [7:0] f(input int x); return x + 1; endfunction
  parameter logic [7:0] P = f(2);
endpackage
module top(output logic [7:0] o);
  always_comb o = pk::P;
endmodule
