package pk;
  typedef logic [5:0] w_t;
endpackage
module m #(parameter type T = pk::w_t) (input logic c, output logic o);
  for (genvar i = 0; i < 3; i++) begin : g
    T [i:0] v;
    always_ff @(posedge c) v <= '0;
    if (i == 2) begin : k
      assign o = ^v;
    end
  end
endmodule
module top (input logic c, output logic o);
  m u (.c(c), .o(o));
endmodule
