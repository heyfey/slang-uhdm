module m #(parameter type T = logic [3:0]) (input logic c, output logic o);
  if (1) begin : g
    T [1:0] a, b;
    always_ff @(posedge c) begin a <= '0; b <= '1; end
    assign o = ^a ^ ^b;
  end
endmodule
module top (input logic c, output logic o);
  m u (.c(c), .o(o));
endmodule
