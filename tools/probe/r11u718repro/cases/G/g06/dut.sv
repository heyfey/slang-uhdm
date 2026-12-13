package pq;
  typedef logic [3:0] v_t;
endpackage
package pk;
  function automatic pq::v_t f(int unsigned n);
    automatic pq::v_t r;
    r = n + 1;
    return r;
  endfunction
endpackage
module top (output logic [3:0] o);
  localparam pq::v_t X = pk::f(3);
  assign o = '0;
endmodule
