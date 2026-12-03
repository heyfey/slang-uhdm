package pk; parameter int A = 5; endpackage

module top(output logic o);
  localparam logic [3:0] M = pk::A;
  assign o = 1'b0;
endmodule
