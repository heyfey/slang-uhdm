module child #(parameter P = 32) (output logic [7:0] o);
  assign o = 8'd0;
endmodule
module dut (output logic [7:0] o [3]);
  for (genvar g = 0; g < 3; g++) begin : gb
    child #(.P($unsigned(-3))) u (.o(o[g]));
  end
endmodule
