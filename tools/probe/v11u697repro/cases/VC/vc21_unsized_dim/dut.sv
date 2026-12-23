module m #(parameter type T = logic [3:0]) (input logic c, output logic o);
  if (1) begin : g
    T ['h1:'b0] v;
    T [4'd2:0] w;
    always_ff @(posedge c) begin v <= '0; w <= '0; end
    assign o = ^v ^ ^w;
  end
endmodule
module top (input logic c, output logic o);
  m u (.c(c), .o(o));
endmodule
