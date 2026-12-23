module holder(input logic [1:0] d, output logic q);
  for (genvar i = 0; i < 2; i++) begin : g
    enum logic [1:0] {A, B} s1, s2;
    assign s1 = d[i] ? B : A;
    assign s2 = d[i] ? A : B;
  end
  assign q = (g[0].s1 == g[1].s2);
endmodule
module top(input logic [3:0] d, output logic [1:0] o);
  if (1) begin : w
    holder h (.d(d[1:0]), .q(o[0]));
  end
  holder h2 (.d(d[3:2]), .q(o[1]));
endmodule
