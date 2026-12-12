module m #(parameter int D = 4, parameter type T = logic [15:0]) (input logic c, output logic o);
  if (D > 1) begin : g
    T [D-1:0] v;
    always_ff @(posedge c) v <= '0;
    assign o = ^v;
  end
endmodule
module top (input logic c, output logic o);
  m u (.c(c), .o(o));
endmodule
