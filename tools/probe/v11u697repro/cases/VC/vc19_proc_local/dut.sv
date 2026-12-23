module m #(parameter type T = logic [3:0]) (input logic c, output logic o);
  if (1) begin : g
    T [1:0] v;
    always_comb begin
      T [1:0] t;
      t = '1;
      v = t;
    end
    assign o = ^v;
  end
endmodule
module top (input logic c, output logic o);
  m u (.c(c), .o(o));
endmodule
