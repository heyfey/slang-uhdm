module ch(input logic a, output logic y);
  assign y = ~a;
endmodule
module top(input logic [1:0] a, output logic [1:0] o, output logic q);
  logic [1:0] w;
  logic [1:0] x;
  assign x[0] = a[1];
  assign x[1] = a[0];
  ch c [1:0] (.a(x), .y(w));
  always_comb begin
    o = w;
    q = w[0] ^ x[1];
  end
endmodule
