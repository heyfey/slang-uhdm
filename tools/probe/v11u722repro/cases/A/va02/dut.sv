module leaf #(parameter logic [1:0][3:0] P = '0) (output logic [7:0] o);
  assign o = P;
endmodule
module mid #(parameter logic [7:0] C = 8'h12) (output logic [7:0] o);
  localparam logic [1:0][3:0] LC = {C[3:0], 4'hF};
  leaf #(.P(LC)) u (.o(o));
endmodule
module top (output logic [7:0] a, b);
  mid m0 (.o(a));
  mid #(.C(8'hAB)) m1 (.o(b));
endmodule
