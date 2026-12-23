module child #(parameter logic [3:0][7:0] P = '{default: 8'h3C}) (output logic [7:0] o);
  assign o = P[2];
endmodule
module dut (output logic [15:0] o);
  child u1 (.o(o[7:0]));
  child #(.P(32'hA1B2C3D4)) u2 (.o(o[15:8]));
endmodule
