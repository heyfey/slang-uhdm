package p;
  typedef enum logic [3:0] {A = 4'd0, B = 4'd15} t_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  function automatic t_t f(input logic a);
    f = a ? B : A;
  endfunction
  assign o = f(s);
endmodule
