module snk (input logic [7:0] d, output logic [7:0] q);
  assign q = d;
endmodule

module mid #(parameter int SH = 2) (output logic [7:0] q [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    snk s(.d({4'b0001 << i, 4'b0}), .q(q[i]));
  end
endmodule

module top(output logic [7:0] q [3]);
  mid #(.SH(5)) m(.q(q));
endmodule
