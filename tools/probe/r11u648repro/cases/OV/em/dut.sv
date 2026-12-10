package q;
  typedef enum int {K0, K1, K2, K3} k_e;
endpackage
module c #(parameter int NC = 1) (output logic [7:0] o);
  assign o = NC;
endmodule
module dut import q::*; #(parameter int N = 3) (output logic [7:0] o);
  c #(.NC(K3-1)) u (.o(o));
endmodule
