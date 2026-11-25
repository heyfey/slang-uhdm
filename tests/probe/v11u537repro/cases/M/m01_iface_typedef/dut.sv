interface ifc(output logic o);
  typedef struct packed {
    logic [1:0] a;
    logic b;
  } s_t;
  localparam s_t P = '{a: 2'd2, b: 1'b1};
  assign o = P.b;
endinterface
module top(output logic o);
  ifc i(.o(o));
endmodule
