module top(output logic [7:0] o);
  localparam A = 8'd6;
  if (1) begin : g
    localparam B = 8'd3;
    assign o = A ^ B;
  end
endmodule
