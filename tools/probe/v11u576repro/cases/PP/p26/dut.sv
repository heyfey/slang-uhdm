package pq;
  typedef struct packed { logic hi; logic [6:0] lo; } rec_t;
  localparam logic [7:0] KK = 8'd9;
  function automatic logic [6:0] mix7(input logic [7:0] u, input logic [7:0] v); return u[6:0] ^ v[6:0]; endfunction
  function automatic rec_t build(input logic [7:0] s);
    return '{hi: s[7], lo: mix7(s, KK)};
  endfunction
endpackage
module dut (input logic [7:0] s, output pq::rec_t m);
  always_comb m = pq::build(s);
endmodule
