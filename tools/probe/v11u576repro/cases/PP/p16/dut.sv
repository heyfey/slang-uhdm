package pq;
  typedef struct packed { logic hi; logic [6:0] lo; } rec_t;
  function automatic logic [6:0] low7(input logic [7:0] u);
    return u[6:0];
  endfunction
  localparam rec_t PR = '{hi: 1'b1, lo: low7(8'd5)};
  function automatic rec_t build(input logic [7:0] s);
    return PR;
  endfunction
endpackage
module dut (input logic [7:0] s, output pq::rec_t m);
  always_comb m = pq::build(s);
endmodule
