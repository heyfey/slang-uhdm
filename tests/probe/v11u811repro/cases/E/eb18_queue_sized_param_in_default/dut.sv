module dut #(parameter int N = 3) (output logic [7:0] o);
  localparam logic [7:0] T [N] = '{default: 8'h5A};
  assign o = 8'h0;
endmodule
