module dut #(parameter byte P = 8'b01111111)(output logic [7:0] o);
  assign o = P + 8'b10000001;
endmodule
