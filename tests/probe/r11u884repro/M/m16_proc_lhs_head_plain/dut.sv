module top (output logic z);
  if (1) begin : a
    for (genvar j = 0; j < 2; j++) begin : h
      logic y;
    end
  end
  initial a.h[1].y = 1;
  assign z = 1'b0;
endmodule
