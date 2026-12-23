package pk;
  function automatic int f(input int n);
    return 32'd5;
  endfunction
endpackage
module m #(parameter int P = pk::f(1)) (output logic [31:0] s);
  assign s = P + 1;
endmodule
module dut (output logic [31:0] s);
  m u (.s);
endmodule
