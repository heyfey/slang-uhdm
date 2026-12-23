// v11u500 attack: default is an enum typedef.
package pe;
  typedef enum logic [2:0] { E0, E1, E2 } st_t;
  typedef enum logic [4:0] { F0, F1 } st5_t;
endpackage
module leaf #(parameter type state_t = pe::st_t) (output logic o);
  localparam int SW = $bits(state_t);
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  leaf u1 (.o(o1));
  leaf #(.state_t(pe::st5_t)) u2 (.o(o2));
endmodule
