typedef logic [3:0] ua_t [0:2];
module dut (output logic [3:0] o);
  ua_t v;
  always_comb begin
    v = ua_t'{1: 4'd5, default: 4'd0};
    o = v[1];
  end
endmodule
