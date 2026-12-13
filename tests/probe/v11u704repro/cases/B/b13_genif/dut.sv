module top #(parameter logic [1:0][31:0] P = '{default: 'd5}) (output logic [63:0] o);
  if (1) begin : g
    localparam int unsigned X = P[1];
    assign o[31:0] = X;
  end
  assign o[63:32] = '0;
endmodule
