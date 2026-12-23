package pk;
  parameter logic [3:0] PV = 4'h6;
  typedef logic [3:0] t_t;
  function automatic logic [3:0] f(int a);
    return a + 1;
  endfunction
  function automatic int sg(input signed b, input int k);
    return b + k;
  endfunction
endpackage
module top import pk::*; (output logic [3:0] o = PV, output logic [3:0] q = pk::PV);
endmodule
