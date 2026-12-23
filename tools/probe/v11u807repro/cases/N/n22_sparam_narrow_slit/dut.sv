module dut #(parameter logic signed [7:0] P = 4'sb1111)(output logic [7:0] o);
  assign o = P + 8'b00000001;
endmodule
