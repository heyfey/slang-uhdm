package pk;
  typedef enum int {A0, A1, A2} e_t;
  function automatic int f(input int n);
    return 32'd2;
  endfunction
endpackage
module dut (output logic [31:0] s);
  parameter pk::e_t P = pk::e_t'(pk::f(1));
  parameter int Q = pk::f(1);
  assign s = P + Q;
endmodule
