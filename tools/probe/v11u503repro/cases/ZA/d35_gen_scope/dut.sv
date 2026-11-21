module top(output logic [7:0] o);
  if (1) begin : g
    localparam logic [7:0] L = 4'bx1;
    assign o = L;
  end
endmodule
