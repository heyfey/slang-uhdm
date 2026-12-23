parameter logic [7:0] A = {4'h1, 4'h2};
module top(output logic o);
  localparam logic [3:0] M = A;
  assign o = 1'b0;
endmodule
