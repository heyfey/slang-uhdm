package pa;
  typedef enum logic [62:0] {KA = 4'd1 << 59, KB = 1} k_e;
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
