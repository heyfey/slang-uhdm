module top #(parameter N = 3) (input logic [7:0] a, output logic [7:0] y);
  class c;
    function logic [7:0] f(input logic [7:0] x);
      logic [7:0] m [N-1:0];
      m[0] = x;
      return m[0];
    endfunction
  endclass
  c h = new;
  always_comb y = h.f(a);
endmodule
