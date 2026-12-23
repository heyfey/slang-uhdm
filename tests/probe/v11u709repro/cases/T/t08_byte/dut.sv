package pk;
  function automatic byte f(input int n);
    return 8'd5;
  endfunction
endpackage
module m #(parameter byte P = pk::f(1)) (output logic [7:0] s);
  assign s = P;
endmodule
module dut (output logic [7:0] s);
  m u (.s);
endmodule
