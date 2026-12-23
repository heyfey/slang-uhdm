module leaf #(parameter int unsigned W = 4, parameter int unsigned Seed = 3) (input logic [W-1:0] d, output logic [W-1:0] o);
  assign o = d ^ W'(Seed);
endmodule
module top_a (input logic [3:0] d, output logic [3:0] o0 [2], output logic [3:0] o1);
  for (genvar i = 0; i < 2; i++) begin : g
    leaf #(.Seed(i)) u (.d(d), .o(o0[i]));
  end
  leaf u1 (.d(d), .o(o1));
endmodule
module top_b (input logic [3:0] d, output logic [3:0] o);
  leaf #(.Seed(4)) u (.d(d), .o(o));
endmodule
