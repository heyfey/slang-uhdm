package pa;
  typedef enum logic [6:0] {KA = 4'd1 << 3'd3, KB = 1} k_e;
endpackage
package pb;
  import pa::*;
  class C;
    k_e k;
  endclass
endpackage
module dut;
  import pb::*;
  C c;
endmodule
