localparam int PN = 2;
typedef logic [(4'd1 << 3):0] ut_t;
module dut (output logic o);
  ut_t v;
  assign o = v[0];
endmodule
