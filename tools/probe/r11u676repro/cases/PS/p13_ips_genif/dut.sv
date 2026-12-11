module top (output logic [3:0] o);
  localparam [10:0] r = 11'b10110011101;
  if (1) begin : g
    assign o = r[7 -: 4];
  end
endmodule
