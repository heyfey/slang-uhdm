package pk;
  typedef struct packed {
    logic [8:0] A;
    logic [4:0] B;
  } t_t;
  localparam t_t DEF = '{A: 9'h012, B: 5'h04};
endpackage
module sub import pk::*; #(parameter t_t pt = DEF) (output logic o);
  logic [7:pt.B] x;
  assign o = x[7];
endmodule
module dut import pk::*; (output logic o, p);
  sub #(.pt('{A: 9'h001, B: 5'h03})) u (.o(o));
  sub v (.o(p));
endmodule
