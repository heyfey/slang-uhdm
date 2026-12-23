parameter logic [15:0] U = 8'b11111111;
module dut(output logic [7:0] o);
  assign o = U + 8'b00000001;
endmodule
