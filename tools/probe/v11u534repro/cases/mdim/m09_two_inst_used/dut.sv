module child #(parameter logic [3:0][1:0] Q = {8'hA5},
               parameter logic [3:0][1:0] P = Q) (output logic [7:0] o);
  assign o = P;
endmodule
module top (output logic [7:0] o1, o2);
  child u1 (.o(o1));
  child #(.Q(8'h3C)) u2 (.o(o2));
endmodule
