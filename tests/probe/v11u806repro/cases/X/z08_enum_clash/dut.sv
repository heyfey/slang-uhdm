package pa;
  typedef enum {A, B} e_t;
  parameter int M = 2;
endpackage
package pb;
  typedef enum {C, A2} f_t;
  parameter int B = 7;
endpackage
module dut import pa::*; import pb::B; (output int o);
  assign o = B + M;
endmodule
