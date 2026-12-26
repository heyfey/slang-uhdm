module top(output logic [31:0] o);
  localparam [7:0] p = 5;
  if (1) begin : g
    assign o = p;
  end
endmodule
