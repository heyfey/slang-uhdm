module c #(parameter type t = logic [1:0]) (input logic s, output logic [3:0] o0, o1);
  assign o0 = s ? t'(1) : t'(0);
endmodule
module top (input logic s, output logic [3:0] o0, o1);
  c #(.t(logic [3:0])) u (.s(s), .o0(o0), .o1(o1));
endmodule
