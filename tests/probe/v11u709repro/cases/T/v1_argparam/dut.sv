package pk;
  function automatic int unsigned f(input int n);
    return 'd5;
  endfunction
endpackage
module m #(parameter int N = 1, parameter int unsigned P = pk::f(N)) (output logic [31:0] s);
  assign s = P;
endmodule
module dut (output logic [31:0] s);
  m u (.s);
endmodule
