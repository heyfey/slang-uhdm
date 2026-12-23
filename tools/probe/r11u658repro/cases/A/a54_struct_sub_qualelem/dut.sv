package q;
  typedef struct packed {logic [1:0] a;} e_t;
endpackage
package p;
  localparam int unsigned N = 3;
  typedef q::e_t [N-1:0] arr_t;
endpackage
module dut; endmodule
