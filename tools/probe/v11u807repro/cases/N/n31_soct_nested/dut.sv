module dut #(parameter logic signed [7:0] P = 8'so377)(output logic [7:0] o);
  assign o = (P + 8'o000) + 8'o001;
endmodule
