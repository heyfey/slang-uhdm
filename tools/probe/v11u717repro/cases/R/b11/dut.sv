package pk;
  function automatic int f(input int n);
    return (n > 4) ? n : 1;
  endfunction
  parameter int P = f(8);
endpackage
module top import pk::*; #(parameter int M = f(8)) (output logic [31:0] o);
  assign o = P + M;
endmodule
