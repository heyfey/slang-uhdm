module m #(parameter int D = 0, parameter type T = logic) (input logic c, output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    T [D-1:0] v;
    always_ff @(posedge c) v <= '0;
    assign o[i] = ^v;
  end
endmodule
module top (input logic c, output logic [2:0] o);
  m #(.D(4), .T(logic [15:0])) u (.c(c), .o(o));
endmodule
