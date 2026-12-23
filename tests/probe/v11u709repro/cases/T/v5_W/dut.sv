package pk;
  function automatic int unsigned f(input int unsigned n);
    return 32'd5;
  endfunction
endpackage
module m #(parameter int unsigned P = pk::f(1)) (output logic [P-1:0] s);
  assign s = '0;
endmodule
module dut (output logic [4:0] s);
  m u (.s);
endmodule
