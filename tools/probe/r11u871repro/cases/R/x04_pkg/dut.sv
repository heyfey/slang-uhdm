package p;
  typedef logic ['d4 + 'b110 : 0] t_t;
  parameter ['d1 + 'd1 : 0] Q = 0;
endpackage
module top;
  p::t_t v;
  logic ['d4 + 'd5 : 0] x;
  function automatic logic ['d1 + 'd2 : 0] f();
    logic ['d2 + 'd2 : 0] l;
    return 0;
  endfunction
endmodule
