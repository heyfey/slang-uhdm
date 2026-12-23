package pk;
  function automatic bit [15:0] f(input int n);
    return 16'd5;
  endfunction
endpackage
module m #(parameter int P = pk::f(1)) (output logic [15:0] s);
  assign s = P;
endmodule
module dut (output logic [15:0] s);
  m u (.s);
endmodule
