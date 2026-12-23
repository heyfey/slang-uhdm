module leaf (output logic [7:0] q [2]);
  for (genvar k = 0; k < 2; k++) begin : g
    if (k == 1) begin : h
      localparam logic [7:0] D = 8'd5;
      assign q[k] = D;
    end else begin : z
      assign q[k] = '0;
    end
  end
endmodule
module top (output logic [7:0] q0 [2]);
  leaf u0 (.q(q0));
endmodule
