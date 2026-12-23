module top(output logic [7:0] o);
  var logic [1:0][3:0] v = '{default: 4'hD};
  assign o = v;
endmodule
