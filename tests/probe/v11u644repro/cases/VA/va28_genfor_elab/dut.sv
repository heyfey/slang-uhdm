package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic [1:0] s, output logic [7:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    function automatic t_t f(input logic a);
      f = {4{a}};
    endfunction
    assign o[i*4 +: 4] = f(s[i]);
  end
endmodule
