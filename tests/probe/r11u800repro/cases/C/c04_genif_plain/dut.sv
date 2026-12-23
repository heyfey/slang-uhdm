module c #(parameter type t = logic [1:0]) (input logic s, output t o);
  if (1) begin : g
    assign o = t'(s);
  end
endmodule
module top (input logic s, output logic [1:0] o);
  c u (.s(s), .o(o));
endmodule
