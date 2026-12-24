module top (output logic [31:0] o);
  localparam int unsigned D = 128;
  if (1) begin : g
    localparam bit [D-1:0] P = D'(1'b1) << 7;
  end
  assign o = D;
endmodule
