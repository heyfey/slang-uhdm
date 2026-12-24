module top (output logic [63:0] o);
  for (genvar k = 0; k < 3; k++) begin : g
    logic [63:0] v;
    assign v = 'h1 << k;
  end
endmodule
