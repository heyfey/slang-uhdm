typedef logic [1:0][3:0] pa_t;
module dut (output logic [7:0] o);
  always_comb o = pa_t'{4'd1, 4'd2};
endmodule
