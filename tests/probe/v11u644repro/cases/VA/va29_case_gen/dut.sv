package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; #(parameter int M = 1) (input logic s, output logic [3:0] o);
  case (M)
    1: begin : c1
      function automatic t_t f(input logic a);
        f = {4{a}};
      endfunction
      assign o = f(s);
    end
    default: begin : c0
      assign o = '0;
    end
  endcase
endmodule
