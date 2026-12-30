interface ifG6 #(parameter P = 'h5);
  logic [P:0] d;
  modport m (input d);
endinterface
module mG6 (output logic [7:0] o);
  ifG6 u();
  assign o = 8'(u.d);
endmodule
