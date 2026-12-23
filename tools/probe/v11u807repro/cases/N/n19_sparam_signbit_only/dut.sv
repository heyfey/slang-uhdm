module dut #(parameter logic signed [7:0] P = 8'sb10000000)(output logic [7:0] o);
  assign o = P + 8'b10000000;
endmodule
