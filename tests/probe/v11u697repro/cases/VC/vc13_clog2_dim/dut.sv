module m #(parameter int D = 8, parameter type T = logic [3:0]) (input logic c, output logic o);
  if (1) begin : g
    T [$clog2(D)-1:0] v;
    always_ff @(posedge c) v <= '0;
    assign o = ^v;
  end
endmodule
module top (input logic c, output logic o);
  m u (.c(c), .o(o));
endmodule
