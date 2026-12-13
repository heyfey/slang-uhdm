package pk;
  function automatic int unsigned f (input int unsigned n);
    int unsigned r;
    r = 32'd1;
    return r;
  endfunction
endpackage
module m #(parameter int unsigned N = 0, parameter int unsigned W = pk::f(N)) (output logic [W-1:0] o);
  assign o = '0;
endmodule
module dut (output logic o);
  m u (.o);
endmodule
