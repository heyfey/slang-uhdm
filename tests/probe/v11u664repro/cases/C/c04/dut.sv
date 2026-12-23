module child(output logic [3:0] o = 4'h5);
endmodule
module dut(output logic [3:0] w [2]);
  child u[1:0] (.o(w));
endmodule
