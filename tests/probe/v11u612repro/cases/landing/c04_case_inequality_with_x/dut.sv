module dut #(parameter logic [3:0] MASK = 4'b0110) (output logic o);
  localparam bit HAS = (MASK !== 4'bxxxx);
  assign o = HAS;
endmodule
