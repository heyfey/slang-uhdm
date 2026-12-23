package pk;
  typedef bit [15:0] w_t;
  function automatic w_t f(input int n);
    return 16'd9;
  endfunction
endpackage
module dut (output logic [15:0] s);
  parameter int P = pk::f(1);
  assign s = P;
endmodule
