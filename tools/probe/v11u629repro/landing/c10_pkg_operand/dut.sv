package pk; localparam int P = 255; endpackage
module dut (output logic [7:0] o);
  assign o = 8'(pk::P) - 8'd1;
endmodule
