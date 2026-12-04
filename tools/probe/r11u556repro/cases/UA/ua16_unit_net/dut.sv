// a file-scope net
wire [3:0] w = 4'd5;
module top(output logic [3:0] o);
  assign o = w;
endmodule
