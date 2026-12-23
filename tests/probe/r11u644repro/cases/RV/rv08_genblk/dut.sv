package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  if (1) begin : g
    function automatic t_t f(input logic a);
      f = {4{a}};
    endfunction
    assign o = f(s);
  end
endmodule
