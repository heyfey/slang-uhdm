package pk;
  function automatic int unsigned f (input int unsigned n);
    return 32'd1;
  endfunction
endpackage
module m #(parameter int unsigned N = 0) (output int unsigned o);
  assign o = pk::f(N);
endmodule
module dut (output int unsigned o);
  m u (.o);
endmodule
