module dut (output logic [15:0] o);
  typedef logic [3:0] ent_t;
  ent_t [3:0] v;
  assign v = '0;
  assign o = v;
endmodule
