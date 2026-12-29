module top(input a, output [3:0] z);
  genvar i;
  for (i = 0; i < 3; i = i + 1) begin : g
    logic [3:0] v;
    assign v = {4{a}};
  end
  assign z = g[0].v;
endmodule
