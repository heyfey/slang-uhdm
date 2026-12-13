package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module mm #(parameter int W = 2, parameter type DT = logic) (input logic i, output logic o);
  typedef struct packed { DT [W-1:0] fld; logic tag; } rec_t;
  rec_t rv;
  assign rv = '0;
  assign o = rv.tag ^ i;
endmodule
module dut (input logic i, output logic o);
  mm #(.W(3)) u (.i, .o);
endmodule
