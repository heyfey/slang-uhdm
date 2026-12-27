module sub #(parameter int P = 2) (input logic [7:0] d, output logic [7:0] q);
  assign q = d + 8'(P);
endmodule
module top (input logic [3:0] a [3], input logic [7:0] b);
  for (genvar i = 0; i < 3; i++) begin : g
    if (i > 0) begin : c
      logic [7:0] v;
      sub u (.d($bits(a[i])'(b)), .q(v));
    end
  end
endmodule
