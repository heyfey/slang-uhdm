module child(input logic [3:0] i = 4'h5, output logic [3:0] o);
  assign o = i;
endmodule
module dut(output logic [3:0] w);
  child u(.o(w));
endmodule
