package pa;
  typedef enum logic [31:0] {KA = 31'd1 << 1, KB = 1} k_e;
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
