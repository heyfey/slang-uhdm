package pa;
  typedef enum logic [3:0] {KA = 1'd1 << 3, KB = 1} k_e;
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
