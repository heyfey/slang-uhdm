module top(input a, output [3:0] z);
  if (1) begin : g
    logic [3:0] v;
    assign v = {4{a}};
  end
  assign z = g.v;
endmodule
