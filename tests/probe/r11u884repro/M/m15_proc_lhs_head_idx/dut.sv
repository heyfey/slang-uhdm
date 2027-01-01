module top (output logic z);
  for (genvar i = 0; i < 2; i++) begin : a
    for (genvar j = 0; j < 2; j++) begin : h
      logic y;
    end
  end
  initial a[1].h[1].y = 1;
  assign z = 1'b0;
endmodule
