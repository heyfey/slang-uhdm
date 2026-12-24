module top (output logic [31:0] o);
  for (genvar g = 0; g < 3; g++) begin : gl
    initial if (g == 0) o = $size(bit unsigned [3:0]);
  end
endmodule
