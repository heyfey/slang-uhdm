module leaf #(parameter logic [3:0][1:0] S = 8'h0) (output logic [7:0] o);
  assign o = S;
endmodule
module mid #(parameter logic [3:0][1:0] Q = {8'hA5},
             parameter logic [3:0][1:0] P = Q) (output logic [7:0] o);
  leaf #(.S(P)) l (.o(o));
endmodule
module top (output logic [7:0] o);
  mid m (.o(o));
endmodule
