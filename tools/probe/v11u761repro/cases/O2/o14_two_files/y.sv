module mb(output logic o);
  import pk::*;
  function automatic logic f_mb(pk::s_t x);
    return x == x;
  endfunction
  assign o = 1'b0;
endmodule
module top(output logic [1:0] o);
  mb u0(.o(o[0]));
  ma u1(.o(o[1]));
endmodule
