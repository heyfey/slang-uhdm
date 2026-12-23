module c #(parameter type t = logic [1:0]) (input logic s, output t o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = s ? t'(1) : t'(0);
  end
endmodule
module top (input logic s, output logic [1:0] o [3]);
  c u (.s(s), .o(o));
endmodule
