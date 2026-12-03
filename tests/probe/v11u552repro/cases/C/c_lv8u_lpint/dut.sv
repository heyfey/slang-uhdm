parameter logic [7:0] A = 'h5A;
module top(output logic o);
  localparam int M = A;
  assign o = 1'b0;
endmodule
