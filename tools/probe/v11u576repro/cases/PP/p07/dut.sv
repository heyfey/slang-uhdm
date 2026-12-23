package pq;
  typedef struct packed { logic hi; logic [6:0] lo; } rec_t;
  function automatic logic [6:0] low7(input logic [7:0] u);
    return u[6:0];
  endfunction
  localparam logic [7:0] KK = 8'd9;
  function automatic rec_t build(input logic [7:0] s);
    return '{hi: s[7], lo: low7(KK)};
  endfunction
endpackage
module dut (input logic [7:0] s, output pq::rec_t m);
  always_comb m = pq::build(s);
endmodule
