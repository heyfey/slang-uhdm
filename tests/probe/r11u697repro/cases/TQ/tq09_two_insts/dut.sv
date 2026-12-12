module m #(parameter int D = 0, parameter type T = logic) (input logic c, output logic o);
  if (D > 1) begin : g
    T [D-1:0] v;
    always_ff @(posedge c) v <= '0;
    assign o = ^v;
  end
endmodule
module top (input logic c, output logic o, output logic o2, output logic o3);
  m #(.D(4), .T(logic [15:0])) u (.c(c), .o(o));
  m #(.D(2), .T(logic [7:0])) u2 (.c(c), .o(o2));
  m #(.D(3), .T(logic [3:0])) u3 (.c(c), .o(o3));
endmodule
