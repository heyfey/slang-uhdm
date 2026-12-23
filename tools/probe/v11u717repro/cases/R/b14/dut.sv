package pk;
  function automatic int f(input int n);
    return $clog2(n);
  endfunction
  parameter logic [3:0] P = f(8);
endpackage
module top import pk::*; #(parameter logic [3:0] M = f(8)) (output logic [31:0] o);
  assign o = P + M;
endmodule
