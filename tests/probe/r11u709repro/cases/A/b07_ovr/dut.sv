package pk;
  function automatic int unsigned f (input int unsigned n);
    return 32'd1;
  endfunction
endpackage
module m #(parameter int unsigned N = 0, parameter int unsigned W = pk::f(N)) (output logic [W-1:0] o);
  assign o = '0;
endmodule
module dut (output logic o);
  m #(.N(3)) u (.o);
endmodule
