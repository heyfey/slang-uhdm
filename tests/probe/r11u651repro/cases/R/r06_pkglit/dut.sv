package pk;
  localparam a = 20'h5;
endpackage
module top import pk::*; (output logic [19:0] o);
  assign o = a;
endmodule
