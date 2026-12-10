module sub #(parameter type T = logic) (output logic [7:0] o);
  assign o = '0;
endmodule
module top(output logic [7:0] o);
  sub #(.T(enum logic [7:0] {PT0 = 8'h3c, PT1})) u(.o(o));
endmodule
