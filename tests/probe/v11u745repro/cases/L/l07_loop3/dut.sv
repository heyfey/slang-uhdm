module leaf (output logic [7:0] q [3]);
  for (genvar k = 0; k < 3; k++) begin : g
    localparam logic [7:0] D = 8'd5;
    assign q[k] = D;
  end
endmodule
module top (output logic [7:0] q0 [3]);
  leaf u0 (.q(q0));
endmodule
