module dut(output logic [7:0] o);
  assign o = {2{4'b1111}} + 8'b00000000;
endmodule
