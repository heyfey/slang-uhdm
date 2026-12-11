module child(output logic [3:0] o = 4'h5);
endmodule
module dut;
  child u(.o());
endmodule
