module dut(output logic [7:0] o);
  localparam bit X = 1'b1;
  localparam bit T [3] = '{default: X};
  assign o = 8'h0;
endmodule
