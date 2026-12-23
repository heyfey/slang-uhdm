package pq;
  typedef logic [6:0] arr_t [2];
  function automatic logic [6:0] low7(input logic [7:0] u); return u[6:0]; endfunction
  function automatic logic [13:0] build(input logic [7:0] s);
    arr_t a;
    a = '{2{low7(s)}};
    return {a[0], a[1]};
  endfunction
endpackage
module dut (input logic [7:0] s, output logic [13:0] m);
  always_comb m = pq::build(s);
endmodule
