module top (output logic [63:0] o);
  for (genvar k = 0; k < 3; k++) begin : g
    logic [63:0] v;
    assign v = 4'd1 >> 3;
  end
endmodule
