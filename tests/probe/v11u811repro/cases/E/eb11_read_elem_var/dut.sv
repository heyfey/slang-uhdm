module dut(input logic [1:0] i, output logic [7:0] o);
  localparam logic [7:0] T [3] = '{default: 8'h5A};
  assign o = T[i];
endmodule
