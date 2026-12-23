module child #(parameter P = 32) (output logic [7:0] o);
  assign o = 8'd0;
endmodule
module dut (output logic [7:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    child #(.P($unsigned(-i - 1))) u (.o(o[i]));
  end
endmodule
