package pk;
  typedef union packed {
    logic [1:0] a;
    logic [1:0] b;
  } t_t;
  parameter t_t P[2] = '{2'b01, 2'b10};
endpackage
module mb (input logic [1:0] i, output logic o);
  function automatic logic f(pk::t_t x);
    return x.a[0];
  endfunction
  assign o = f(i);
endmodule
module md (input logic [1:0] i, output logic o);
  function automatic logic g(pk::t_t   x);
    return x.a[0];
  endfunction
  assign o = g(i);
endmodule
module mc import pk::*; (input logic i, output logic o);
  assign o = i;
endmodule
module top (input logic [1:0] i, output logic [2:0] o);
  mb u_mb (.i(i), .o(o[0]));
  mc u_mc (.i(i[0]), .o(o[1]));
  md u_md (.i(i), .o(o[2]));
endmodule
