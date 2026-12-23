module dut(output logic [7:0] o);
  localparam bit [7:0] T [3] = '{default: '1};
  assign o = 8'h0;
endmodule
