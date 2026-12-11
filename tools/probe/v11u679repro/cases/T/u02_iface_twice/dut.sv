interface ifc #(parameter type T = logic);
  typedef T [1:0] it_t;
  typedef it_t [1:0] it2_t;
  it_t v;
  it2_t v2;
endinterface
module dut(output logic o);
  ifc f0();
  ifc #(.T(logic [1:0])) f1();
endmodule
