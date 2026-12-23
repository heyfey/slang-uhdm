package p;
  typedef struct packed { logic [31:0] a; } s_t;
  parameter s_t P = '{a: 32'd5};
endpackage
module top(output logic [31:0] o);
  import p::*;
  function automatic logic [31:0] f();
    return P.a;
  endfunction
  assign o = f();
endmodule
