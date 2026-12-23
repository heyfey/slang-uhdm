package pk;
  parameter int W = 2;
endpackage
module m #(parameter int D = 3, parameter type T = logic [3:0]) (input logic c, output logic o);
  if (1) begin : g
    T [pk::W:0] v;
    always_ff @(posedge c) v <= '0;
    assign o = ^v;
  end
endmodule
module top (input logic c, output logic o);
  m u (.c(c), .o(o));
endmodule
