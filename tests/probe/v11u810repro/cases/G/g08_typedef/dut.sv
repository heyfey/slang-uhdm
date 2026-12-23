package pb;
  typedef logic [3:0] t_t;
  parameter int N = 3;
endpackage
package pc;
  import pb::t_t;
  export pb::t_t;
endpackage
module dut(output int o);
  import pc::t_t;
  t_t v;
  assign o = v;
endmodule
