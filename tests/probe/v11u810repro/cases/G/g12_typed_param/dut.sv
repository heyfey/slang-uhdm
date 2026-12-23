package pb;
  typedef logic [3:0] t_t;
  parameter t_t N = 4'd3;
endpackage
package pc;
  import pb::N;
  export pb::N;
endpackage
module dut(output logic [3:0] o);
  import pc::N;
  assign o = N;
endmodule
