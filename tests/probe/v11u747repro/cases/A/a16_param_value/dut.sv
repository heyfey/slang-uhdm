`define V(n) n``_W
module top(output logic [7:0] y);
  localparam int A_W = 4;
  localparam int B = `V(A) + 1;
  assign y = B;
endmodule
