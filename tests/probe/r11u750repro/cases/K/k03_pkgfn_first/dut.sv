package p;
  function automatic logic [7:0] g(logic [7:0] x, logic [4:0] r);
    logic [7:0] o;
    o = x;
    o[4:0] ^= r;
    return o;
  endfunction
  function automatic logic [7:0] h(logic [4:0] r);
    return {3'b0, r};
  endfunction
endpackage
module top #(parameter int P = 3) (input logic [7:0] a, output logic [7:0] y);
  assign y = p::g(P + 1, a[4:0]);
endmodule
