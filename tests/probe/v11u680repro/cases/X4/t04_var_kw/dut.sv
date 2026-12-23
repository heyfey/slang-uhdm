module top(output logic [7:0] o);
  var logic [7:0] w [0:1];
  assign w = '{0: 8'h20, default: 8'h30};
  assign o = w[1];
endmodule
