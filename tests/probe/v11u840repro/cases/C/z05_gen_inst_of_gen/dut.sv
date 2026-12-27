module sub #(parameter int P = 2) (input logic [7:0] d, output logic [7:0] q);
  for (genvar k = 0; k < 2; k++) begin : h
    logic [7:0] w;
    always_comb w = (P+k)'(d);
  end
  assign q = d;
endmodule
module top (input logic [7:0] b);
  for (genvar i = 1; i < 3; i++) begin : g
    logic [7:0] v;
    sub #(.P(i+2)) u (.d((i+4)'(b)), .q(v));
  end
endmodule
