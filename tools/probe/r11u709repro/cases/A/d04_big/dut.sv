package pk;
  function automatic int unsigned f (input int unsigned n);
    return 32'd4000000000;
  endfunction
endpackage
module m #(parameter int unsigned N = 0, parameter longint unsigned W = pk::f(N)) (output logic o);
  assign o = W[0];
endmodule
module dut (output logic o);
  m u (.o);
endmodule
