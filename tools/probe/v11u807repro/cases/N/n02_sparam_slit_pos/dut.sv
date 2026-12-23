module dut #(parameter logic signed [7:0] P = 8'sb01111111)(output logic [7:0] o);
  assign o = P + 8'b10000001;
endmodule
