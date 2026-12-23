`define BN(V) 4``'d``V
module top(output logic [3:0] y);
  assign y = `BN(5) + 4'd1;
endmodule
