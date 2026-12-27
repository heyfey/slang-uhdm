module sub #(parameter int P = 2) (input logic [7:0] d, output logic [7:0] q);
  assign q = d + 8'(P);
endmodule
module top #(parameter int P = 4) (input logic [3:0] a [3], input logic [7:0] b);
  typedef logic [4:0] t_t;
  for (genvar j = 0; j < 2; j++) begin : go
    for (genvar i = 0; i < 2; i++) begin : g
      localparam int L = 4;
      logic [7:0] v; sub u (.d($size(a)'(b)), .q(v));
    end
  end
endmodule
