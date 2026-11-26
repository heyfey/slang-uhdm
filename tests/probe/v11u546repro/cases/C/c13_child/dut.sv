module child #(parameter int P = 2)(input wire [2:0] sel, input wire [3:0] e, output wire o);
  function automatic [2:0] f(input [2:0] x); f = x + P[2:0]; endfunction
  assign o = e >= f(sel);
endmodule
module dut(input wire [2:0] sel, input wire [3:0] e, output wire o1, output wire o2);
  child #(1) c1(sel, e, o1);
  child #(3) c2(sel, e, o2);
endmodule
