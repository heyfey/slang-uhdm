package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
  typedef e_t [2:0] darr_t;
endpackage
interface ifc #(parameter p::arr_t P = '{default: p::C});
  logic [1:0] v;
endinterface
module dut (output logic [1:0] y);
  ifc i ();
  assign y = i.v;
endmodule
