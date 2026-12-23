package pk;
  typedef struct packed {
    logic [8:0] A;
    logic [4:0] B;
  } t_t;
  localparam t_t DEF = '{A: 9'h012, B: 5'h04};
endpackage
interface ifc import pk::*; #(parameter t_t pt = DEF) ();
  logic [7:pt.B] x;
endinterface
module dut import pk::*; (output logic o);
  ifc u ();
  assign o = u.x[7];
endmodule
