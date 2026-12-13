package pk;
  function automatic int unsigned f (input int unsigned n);
    return 32'd1;
  endfunction
endpackage
module m #(parameter int unsigned N = 0) (output logic o);
  localparam int unsigned W = pk::f(N);
  assign o = W[0];
endmodule
module dut (output logic o);
  m u (.o);
endmodule
