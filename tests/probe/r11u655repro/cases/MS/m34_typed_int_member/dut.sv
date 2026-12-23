package pk;
  typedef struct packed {
    logic [8:0] A;
    logic [4:0] B;
  } t_t;
  localparam t_t DEF = '{A: 9'h012, B: 5'h04};
endpackage
package pk2;
  typedef struct packed { int NB; int LO; } c_t;
  localparam c_t D2 = '{NB: 4, LO: 4};
endpackage
module dut #(parameter pk2::c_t pt = pk2::D2) (input logic [7:pt.LO] a, output logic o);
  assign o = a[7];
endmodule
