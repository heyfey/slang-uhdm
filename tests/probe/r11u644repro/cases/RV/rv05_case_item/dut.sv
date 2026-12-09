package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  function automatic t_t f(input logic a);
    case (a)
      1'b0: f = {4{a}};
      default: f = 4'd2;
    endcase
  endfunction
  assign o = f(s);
endmodule
