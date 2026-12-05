package pq;
  typedef struct packed { logic hi; logic [6:0] lo; } rec_t;
  typedef struct packed { rec_t a; rec_t b; } pair_t;
  function automatic logic [6:0] low7(input logic [7:0] u); return u[6:0]; endfunction
  function automatic pair_t build(input logic [7:0] s);
    return '{a: '{hi: s[7], lo: low7(s)}, b: '{default: '0}};
  endfunction
endpackage
module dut (input logic [7:0] s, output pq::pair_t m);
  always_comb m = pq::build(s);
endmodule
