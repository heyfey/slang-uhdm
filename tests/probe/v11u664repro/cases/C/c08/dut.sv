module child(output logic [3:0] o = 4'h5);
endmodule
module dut(output logic [3:0] w, v);
  child u1(.o(w));
  child u2(.o(v));
endmodule
