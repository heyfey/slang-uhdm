package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module mm #(parameter type DT = logic) (input logic i, output logic o);
  typedef struct packed { DT [1:0] fld; logic tag; } rec_t;
  rec_t rv;
  assign rv = '0;
  assign o = rv.tag ^ i;
endmodule
module dut (input logic i, output logic o, output logic o2);
  mm u (.i, .o);
  mm #(.DT(bit)) u2 (.i, .o(o2));
endmodule
