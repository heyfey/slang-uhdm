module dut(output logic [7:0] o);
  localparam real X = 1.5;
  localparam real T [3] = '{default: X};
  assign o = 8'h0;
endmodule
