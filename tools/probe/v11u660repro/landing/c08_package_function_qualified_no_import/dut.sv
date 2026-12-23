package pk;
  function automatic int f(int a, int b = 3);
    return a + b;
  endfunction
endpackage
module top(output logic [31:0] o);
  localparam int P = pk::f(4);
  assign o = pk::f(2) + P;
endmodule
