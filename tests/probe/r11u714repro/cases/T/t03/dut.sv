module is #(parameter type entry_t = logic) (output logic [7:0] o);
  entry_t [3:0] fwd;
  assign fwd = '0;
  assign o = fwd[0];
endmodule
module top(output logic [7:0] p);
  is #(.entry_t(logic [12:0])) u_is(.o(p));
endmodule
