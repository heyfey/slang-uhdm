module sub #(parameter int P = 2) (input logic [7:0] d, output logic [7:0] q);
  assign q = d + 8'(P);
endmodule
module top (input logic [7:0] b);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam int L = i + 3;
    logic [7:0] v;
    sub #(.P(L)) u (.d((L+1)'(b)), .q(v));
  end
endmodule
