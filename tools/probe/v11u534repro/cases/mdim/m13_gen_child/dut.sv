module child #(parameter logic [3:0][1:0] Q = {8'hA5},
               parameter logic [3:0][1:0] P = Q) (output logic [7:0] o);
  assign o = P;
endmodule
module top (output logic [7:0] o);
  if (1) begin : g
    child u (.o(o));
  end
endmodule
