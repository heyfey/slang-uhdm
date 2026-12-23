package pk;
  function automatic bit f(input int n);
    return 1'd1;
  endfunction
endpackage
module dut (output logic s);
  parameter bit P = pk::f(1);
  assign s = P;
endmodule
