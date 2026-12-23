package pk;
  function automatic int f (input int unsigned n);
    return -32'sd1;
  endfunction
endpackage
module m #(parameter int unsigned N = 0, parameter int W = pk::f(N) + 2) (output logic [W-1:0] o);
  assign o = '0;
endmodule
module dut (output logic o);
  m u (.o);
endmodule
