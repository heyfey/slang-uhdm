module ch #(parameter bit [7:0] P = 8'hA5)(output logic [7:0] q);
  for (genvar i = 0; i < 8; i++) begin : g
    assign q[i] = P[i];
  end
endmodule
module top #(parameter bit [7:0] TP = 8'h11)(output logic [7:0] o [3]);
  localparam bit [7:0] LP = 8'h22;
  ch #(.P(TP)) c0 (.q(o[0]));
  ch #(.P(LP)) c1 (.q(o[1]));
  ch #(.P(TP | 8'h80)) c2 (.q(o[2]));
endmodule
