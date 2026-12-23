package cp;
  parameter logic [3:0][7:0] R2 = '0;
endpackage
module dut #(parameter int W = 2) (output logic [7:0] o);
  assign o = cp::R2[W-1];
endmodule
