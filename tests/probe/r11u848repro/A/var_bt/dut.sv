// task 848 grid A: kind var, escaped name \`x
module top(input logic i, output logic o);
  logic \`x ;
  always_comb \`x = i;
  assign o = \`x ;
endmodule
