package pk;
  function automatic bit f(input int n);
    return 1'd1;
  endfunction
endpackage
module m #(parameter bit P = pk::f(1)) (output logic [P:0] s);
  assign s = '0;
endmodule
module dut (output logic [1:0] s);
  m u (.s);
endmodule
