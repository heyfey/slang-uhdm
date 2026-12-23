module holder(input logic d, output logic q);
  if (1) begin : g
    enum logic [1:0] {A, B} st;
    assign st = d ? B : A;
    assign q = (st == B);
  end
endmodule
module top(input logic [3:0] d, output logic [3:0] o);
  for (genvar i = 0; i < 2; i++) begin : l
    holder h (.d(d[i]), .q(o[i]));
  end
  holder h1 (.d(d[2]), .q(o[2]));
  holder h2 (.d(d[3]), .q(o[3]));
endmodule
