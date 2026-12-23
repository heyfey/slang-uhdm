module top(output logic [19:0] o);
  localparam W = 20;
  localparam a = (W)'(5);
  assign o = a;
endmodule
