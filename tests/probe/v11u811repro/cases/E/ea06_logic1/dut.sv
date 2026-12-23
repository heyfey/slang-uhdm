module dut(output logic [7:0] o);
  localparam logic T [3] = '{default: 1'b1};
  assign o = 8'h0;
endmodule
