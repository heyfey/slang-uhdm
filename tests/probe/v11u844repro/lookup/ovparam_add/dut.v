module sub #(parameter bit = 1)(output [bit+1:0] o);
  assign o = 0;
endmodule
module top(output [3:0] o);
  sub #(.bit(2)) u(.o(o));
endmodule
