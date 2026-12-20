package pk;
  typedef struct packed {
    logic a;
    logic [2:0] b;
  } s_t;
  parameter s_t P = '0;
endpackage
module ma(output logic o);
  import pk::*;
  function automatic logic f_ma(pk::s_t x);
    return x == x;
  endfunction
  assign o = 1'b0;
endmodule
module mab(output logic o);
  import pk::*;
  assign o = 1'b0;
endmodule
module mb(output logic o);
  import pk::*;
  function automatic logic f_mb(pk::s_t x);
    return x == x;
  endfunction
  assign o = 1'b0;
endmodule
module mbc(output logic o);
  import pk::*;
  assign o = 1'b0;
endmodule
module mc(output logic o);
  import pk::*;
  function automatic logic f_mc(pk::s_t x);
    return x == x;
  endfunction
  assign o = 1'b0;
endmodule
module md(output logic o);
  import pk::*;
  assign o = 1'b0;
endmodule
module top(output logic [5:0] o);
  import pk::*;
  ma u0(.o(o[0]));
  mab u1(.o(o[1]));
  mb u2(.o(o[2]));
  mbc u3(.o(o[3]));
  mc u4(.o(o[4]));
  md u5(.o(o[5]));
endmodule
