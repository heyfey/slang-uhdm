package pq;
  typedef logic [15:0] h_t;
endpackage
package pk;
  function automatic pq::h_t f(input pq::h_t a);
    pq::h_t s;
    s = 16'h1234;
    return s ^ a;
  endfunction
endpackage
module dut (input logic [15:0] a, output logic [15:0] b);
  assign b = pk::f(a);
endmodule
