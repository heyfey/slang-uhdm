module mid #(parameter logic [1:0][31:0] P = '{default: 'd5}) (output logic [63:0] o);
  for (genvar d = 0; d < 2; d++) begin : g
    localparam int unsigned X = P[d];
    assign o[d*32 +: 32] = X;
  end
endmodule
module top #(parameter int unsigned R = 16) (output logic [63:0] o);
  localparam logic [1:0][31:0] Q = '{default: R};
  mid #(.P(Q)) u (.o(o));
endmodule
