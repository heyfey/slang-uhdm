module child #(parameter bit [1:0] V = '0) (output logic [1:0] o);
  assign o = V;
endmodule
module top #(parameter bit [1:0][1:0] P = {2{2'h0}}) (output logic [1:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : gi
    child #(.V(P[i])) u_c (.o(o[i]));
  end
endmodule
