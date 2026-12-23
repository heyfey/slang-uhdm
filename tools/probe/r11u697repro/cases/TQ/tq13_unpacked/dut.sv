module m #(parameter int D = 0, parameter type T = logic) (input logic c, output logic o);
  if (D > 1) begin : g
    T v [D];
    always_ff @(posedge c) v[0] <= '0;
    assign o = ^v[0];
  end
endmodule
module top (input logic c, output logic o);
  m #(.D(4), .T(logic [15:0])) u (.c(c), .o(o));
endmodule
