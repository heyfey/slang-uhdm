interface ifc #(parameter type T = logic [3:0]) (input logic c);
  logic o;
  if (1) begin : g
    T [1:0] v;
    always_ff @(posedge c) v <= '0;
    assign o = ^v;
  end
endinterface
module top (input logic c, output logic o);
  ifc i (.c(c));
  assign o = i.o;
endmodule
