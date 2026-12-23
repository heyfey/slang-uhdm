package pq;
  typedef struct packed { logic hi; logic [6:0] lo; } rec_t;
  function automatic logic [6:0] low7(input logic [7:0] u);
    return u[6:0];
  endfunction
  typedef logic [6:0] arr_t [2];
  function automatic rec_t build(input logic [7:0] s);
    arr_t a;
    a = '{low7(s), low7(s)};
    return '{hi: s[7], lo: a[0]};
  endfunction
endpackage
module dut (input logic [7:0] s, output pq::rec_t m);
  always_comb m = pq::build(s);
endmodule
