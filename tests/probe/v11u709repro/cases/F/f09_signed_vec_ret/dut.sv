package pk;
  function automatic bit signed [7:0] f(input int n);
    return 8'd9;
  endfunction
endpackage
module dut (output logic [7:0] s);
  parameter int P = pk::f(1);
  assign s = P;
endmodule
