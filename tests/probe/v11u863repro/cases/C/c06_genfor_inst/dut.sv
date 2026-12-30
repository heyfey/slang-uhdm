module leaf (input logic [P:0] a, output logic [7:0] o);
  parameter P = 3'b101;
  logic [P:0] q;
  assign o = 8'(a);
endmodule
module tC6 (output logic [7:0] o1);
  for (genvar i = 1; i < 4; i++) begin : g
    leaf #(.P(i)) u (.a('0), .o());
  end
  leaf u0 (.a('0), .o(o1));
endmodule
