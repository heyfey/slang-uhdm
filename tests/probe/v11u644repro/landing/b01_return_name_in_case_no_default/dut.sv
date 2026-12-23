package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic [1:0] s, output logic [3:0] o);
  function automatic t_t f(input logic [1:0] a);
    case (a)
      2'd0: f = 4'd1;
      2'd1: f = 4'd2;
    endcase
  endfunction
  assign o = f(s);
endmodule
