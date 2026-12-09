typedef logic signed [3:0] t4_t;
module dut (output logic [3:0] o);
  assign o = t4_t'{1'b1, 1'b0, 1'b1, 1'b1};
endmodule
