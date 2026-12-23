module dut #(parameter logic [7:0] X = 8'h5A, parameter logic [7:0] T [3] = '{default: X}) (output logic [7:0] o);
  assign o = T[1];
endmodule
