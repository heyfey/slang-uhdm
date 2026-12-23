module dut(output logic [7:0] o);
  localparam logic X = 1'b1;
  localparam logic T [3] = '{default: X};
  assign o = 8'h0;
endmodule
