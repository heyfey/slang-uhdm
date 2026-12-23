module sub #(parameter int W = 4) (input logic [1:0] sel, output logic [W-1:0] o);
  typedef logic [W-1:0] tab_t [4];
  function automatic logic [W-1:0] pick(input logic [1:0] s);
    tab_t t;
    for (int i = 0; i < 4; i++) t[i] = W'(i + 1);
    return t[s];
  endfunction
  assign o = pick(sel);
endmodule
module top(input logic [1:0] sel, output logic [3:0] a, output logic [7:0] b, output logic [3:0] c);
  sub #(.W(4)) s4(sel, a);
  sub #(.W(8)) s8(sel, b);
  sub s0(sel, c);
endmodule
