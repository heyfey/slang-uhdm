package pk;
  enum logic [1:0] {PA, PB} [1:0] pv;
  function automatic logic f();
    return pv[0] == PB;
  endfunction
endpackage
module top(output logic o);
  assign o = pk::f();
endmodule
