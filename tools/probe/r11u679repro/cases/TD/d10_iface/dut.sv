interface ifc #(parameter type word_t = logic [7:0]);
  typedef word_t [1:0] pair_t;
  pair_t e;
endinterface
module dut(output logic o);
  ifc i();
endmodule
