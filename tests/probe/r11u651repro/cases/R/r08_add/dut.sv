module top(output logic [19:0] o);
  localparam a = 20'h5 + 20'h1;
  assign o = a;
endmodule
