module dut #(parameter logic signed [7:0] P = 8'sb10000001)(output logic [7:0] o);
  assign o = P + 8'b11111111;
endmodule
