package pk;
  function automatic int f(input int n);
    return 32'd5;
  endfunction
endpackage
module m #(parameter int P = pk::f(1)) (output logic [31:0] s, output logic [7:0] t);
  assign s = P;
  assign t = P;
endmodule
module dut (output logic [31:0] s, output logic [7:0] t);
  m u (.s, .t);
endmodule
