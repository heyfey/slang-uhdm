module dut (input logic [7:0] a, input logic [7:0] b, input logic i, output logic [7:0] o);
  
  assign o = 1.5 ? 8'd1 : 8'd2;
endmodule
