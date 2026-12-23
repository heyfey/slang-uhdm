module leaf #(parameter int W = 1, parameter int E = 2) (input logic [1:0][4:1][3:0] m, output logic [1:0][4:1][3:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i][E:W] = m[i][E:W];
  end
endmodule
module top (input logic [1:0][4:1][3:0] m, output logic [1:0][4:1][3:0] o, output logic [1:0][4:1][3:0] q);
  leaf u0 (.m(m), .o(o));
  leaf #(.W(2), .E(3)) u1 (.m(m), .o(q));
endmodule
