class C;
  localparam int M = 5;
endclass
module dut (output logic [127:0] w);
  assign w = {C::M, 1'b0};
endmodule
