package p;
  typedef logic [3:0] t_t;
endpackage
module top (input logic s, output logic [3:0] o);
  if (1) begin : g
    import p::*;
    function automatic t_t f(input logic a);
      f = {4{a}};
    endfunction
    assign o = f(s);
  end
endmodule
