package pq;
  typedef enum logic [7:0] {E0 = 8'd0, E1 = 8'd17} ev_t;
  typedef struct packed { logic hi; logic [6:0] lo; } rec_t;
  function automatic logic [6:0] mix7(input logic [7:0] u, input logic [7:0] v); return u[6:0] ^ v[6:0]; endfunction
  function automatic rec_t build(input logic [7:0] s);
    return '{hi: s[7], lo: mix7(s, E1)};
  endfunction
endpackage
module dut (input logic [7:0] s, output pq::rec_t m);
  always_comb m = pq::build(s);
endmodule
