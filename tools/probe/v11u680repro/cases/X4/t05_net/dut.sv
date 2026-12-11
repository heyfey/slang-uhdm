module top(output logic [7:0] o);
  wire [7:0] n [0:1];
  assign n = '{default: 8'h40};
  assign o = n[1];
endmodule
