package p;
  localparam logic [7:0] A = 8'd6, B = 8'd3;
endpackage
module top(output logic [7:0] o);
  assign o = p::A ^ p::B;
endmodule
