module c #(parameter type t = logic [1:0]) (input logic s, output t o);
  assign o = s ? t'(1) : t'(0);
endmodule
module top (input logic s, output logic [1:0] o);
  c u (.s(s), .o(o));
endmodule
