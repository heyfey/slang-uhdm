typedef struct packed { logic [3:0] a; logic [3:0] b; } pr_t;
module leaf #(parameter pr_t P = '{a: 4'h1, b: 4'h2}) (output logic [7:0] y);
  assign y = {P.b, P.a};
endmodule
module dut (output logic [7:0] y0, y1, y2);
  leaf l0 (.y(y0));
  leaf #(.P('{a: 4'h3, b: 4'h4})) l1 (.y(y1));
  for (genvar g = 0; g < 3; g++) begin : gx
    if (g == 1) begin : gi leaf #(.P('{default: 4'(g)})) l2 (.y(y2)); end
  end
endmodule
