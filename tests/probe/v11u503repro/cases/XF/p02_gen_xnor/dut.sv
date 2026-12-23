module top(output logic [7:0] o);
  if (1) begin : gb
    assign o = (8'd1 ~^ 8'd2) ^ 8'd3;
  end
endmodule
