package pk;
  typedef logic [2:0] size_t;
endpackage
module dut (input logic [7:0] a, output logic [2:0] o);
  function automatic logic [2:0] f(input logic [7:0] x);
    return pk::size_t'(x);
  endfunction
  assign o = f(a);
endmodule
