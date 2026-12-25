module arb #(parameter int P [1:0]) (input logic v, output logic o);
  assign o = v;
endmodule

module top;
  logic v, o;
  if (0) begin : g
    arb #(.P('{1, 2})) u (.v(v), .o(o));
  end
endmodule
