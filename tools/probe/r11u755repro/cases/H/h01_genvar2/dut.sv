module child #(parameter bit [1:0] V = '0) (output logic [1:0] o);
  assign o = V;
endmodule
module top #(parameter bit [1:0][1:0][1:0] P = {4{2'h0}}) (output logic [1:0] o [2][2]);
  for (genvar i = 0; i < 2; i++) begin : gi
    for (genvar j = 0; j < 2; j++) begin : gj
      child #(.V(P[i][j])) u_c (.o(o[i][j]));
    end
  end
endmodule
