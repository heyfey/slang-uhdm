module m #(parameter int D = 3, parameter type T = logic [3:0]) (input logic c, output logic o);
  if (1) begin : g
    T [D+1:D] v;
    always_ff @(posedge c) v <= '0;
    assign o = ^v;
  end
endmodule
module top (input logic c, output logic o);
  m #(.D(3)) u (.c(c), .o(o));
endmodule
