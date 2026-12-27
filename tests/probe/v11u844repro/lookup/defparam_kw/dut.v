module sub #(parameter var = 1)(output [3:0] o);
  assign o = var;
endmodule
module top(output [3:0] o);
  sub new(.o(o));
  defparam new.var = 3;
endmodule
