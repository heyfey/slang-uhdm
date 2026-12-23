module leaf #(parameter int M = 2) (output logic [7:0] q);
  if (M > 1) begin : g
    localparam logic [7:0] D = 8'd5 + 8'd1;
    assign q = 8'(D);
  end else begin : n
    assign q = '0;
  end
endmodule
module top (output logic [7:0] q0, q1);
  leaf u0 (.q(q0));
  leaf #(.M(3)) u1 (.q(q1));
endmodule
