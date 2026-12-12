module m #(parameter type T = logic signed [3:0]) (input logic c, output logic o);
  if (1) begin : g
    T [1:0] v;
    always_ff @(posedge c) v <= '0;
    assign o = ^v;
  end
endmodule
module top (input logic c, output logic o0, o1);
  m u0 (.c(c), .o(o0));
  m #(.T(bit [2:0])) u1 (.c(c), .o(o1));
endmodule
