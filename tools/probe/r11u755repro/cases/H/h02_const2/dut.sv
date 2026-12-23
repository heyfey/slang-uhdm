module child #(parameter bit [1:0] V = '0) (output logic [1:0] o);
  assign o = V;
endmodule
module top #(parameter bit [1:0][1:0][1:0] P = {4{2'h0}}) (output logic [1:0] o);
  child #(.V(P[1][0])) u_c (.o(o));
endmodule
