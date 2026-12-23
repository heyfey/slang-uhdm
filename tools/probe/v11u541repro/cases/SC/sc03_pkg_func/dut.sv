package pk;
  typedef logic [2:0] size_t;
  function automatic size_t f(input logic [7:0] x);
    return pk::size_t'(x);
  endfunction
endpackage
module dut (input logic [7:0] a, output logic [2:0] o);
  assign o = pk::f(a);
endmodule
