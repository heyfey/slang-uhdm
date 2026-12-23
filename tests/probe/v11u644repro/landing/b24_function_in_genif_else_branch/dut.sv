package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; #(parameter int M = 0) (input logic s, output logic [3:0] o);
  if (M == 1) begin : a
    assign o = '0;
  end else begin : b
    function automatic t_t f(input logic x);
      f = {4{x}};
    endfunction
    assign o = f(s);
  end
endmodule
