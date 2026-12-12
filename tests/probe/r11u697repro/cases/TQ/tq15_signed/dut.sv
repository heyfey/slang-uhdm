
module m #(parameter int D = 0, parameter type T = logic) (input logic c, output logic o);
  if (D > 1) begin : g
    T [D-1:0] v;
    always_ff @(posedge c) v <= '0;
    assign o = ^v;
  end
endmodule
module top (input logic c, output logic o);
  m #(.D(4), .T(logic signed [7:0])) u (.c(c), .o(o));
endmodule
