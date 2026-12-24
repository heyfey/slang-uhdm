package pa;
  typedef enum logic [10:0] {KA = 8'h2 << 3, KB = 1} k_e;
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
