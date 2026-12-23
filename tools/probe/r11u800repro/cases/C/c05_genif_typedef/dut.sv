module c #(parameter type t = logic [1:0]) (input logic s, output t o);
  typedef logic [1:0] u_t;
  if (1) begin : g
    assign o = s ? u_t'(1) : u_t'(0);
  end
endmodule
module top (input logic s, output logic [1:0] o);
  c u (.s(s), .o(o));
endmodule
