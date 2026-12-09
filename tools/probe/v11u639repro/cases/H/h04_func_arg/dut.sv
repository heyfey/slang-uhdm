typedef logic [7:0] b8_t;
module dut (output logic [7:0] o);
  function automatic logic [7:0] f(logic [7:0] v); return v; endfunction
  always_comb o = f(b8_t'{default: 1'b1});
endmodule
