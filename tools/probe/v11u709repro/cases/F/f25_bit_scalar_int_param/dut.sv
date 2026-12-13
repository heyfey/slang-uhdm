package pk;
  function automatic bit f(input int n);
    if (n > 3) return 1'd0;
    return 1'd1;
  endfunction
endpackage
module dut (output logic [31:0] s);
  parameter int P = pk::f(1);
  parameter bit Q = pk::f(5);
  localparam bit R = pk::f(0);
  assign s = P + Q + R;
endmodule
