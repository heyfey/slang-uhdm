package pa;
  parameter int K = 1;
  parameter int M = 2;
endpackage
package pc;
  import pa::*;
  export pa::K;
endpackage
interface bus import pc::*; ();
  logic [K:0] d;
endinterface
module leaf import pc::*; (output int o);
  assign o = K + 1;
endmodule
module dut(output int o, p);
  bus b();
  leaf u1(.o(o));
  leaf u2(.o(p));
endmodule
