module top (output logic [31:0] o);
  localparam int unsigned D = 128;
  for (genvar i = 0; i < 3; i++) begin : g
    localparam bit [D-1:0] P = D'(1'b1) << i;
  end
  assign o = D;
endmodule
