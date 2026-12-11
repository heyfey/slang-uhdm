package pk;
  parameter bit [7:0] PP = 8'h5A;
endpackage
module ch #(parameter bit [7:0] P = 8'hA5)(output logic [7:0] q);
  for (genvar i = 0; i < 8; i++) begin : g
    assign q[i] = P[i];
  end
endmodule
module top(output logic [7:0] o [2]);
  import pk::*;
  ch #(.P(PP)) c0 (.q(o[0]));
  ch #(.P(pk::PP)) c1 (.q(o[1]));
endmodule
