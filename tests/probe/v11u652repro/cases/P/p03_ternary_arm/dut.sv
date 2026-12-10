module wrap (input logic c, output logic [7:0] w);
  localparam int A = 5;
  assign w = c ? A[3:0] : 8'd0;
endmodule
module dut (input logic c, output logic [7:0] w);
  wrap u (.c(c), .w(w));
endmodule
