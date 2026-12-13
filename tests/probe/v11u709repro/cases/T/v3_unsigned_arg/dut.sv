package pk;
  function automatic int unsigned f(input int unsigned n);
    return 32'd5;
  endfunction
endpackage
module m #(parameter int unsigned P = pk::f(1)) (output logic [31:0] s);
  assign s = P;
endmodule
module dut (output logic [31:0] s);
  m u (.s);
endmodule
