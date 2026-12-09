typedef logic [3:0] arr_t [2];
module dut (output logic [3:0] o);
  arr_t v;
  always_comb begin
    v = arr_t'{0: 4'd1, default: 4'd0};
    o = v[0];
  end
endmodule
