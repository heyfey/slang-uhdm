package pk;
  localparam [7:0] p = 5;
endpackage
module top(output logic [31:0] o);
  assign o = pk::p;
endmodule
