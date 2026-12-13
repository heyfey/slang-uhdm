package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module mm #(parameter type DT = logic, parameter type BT = struct packed { DT [1:0] fld; logic tag; }) (input logic i, output logic o);
  BT rv;
  assign rv = '0;
  assign o = rv.tag ^ i;
endmodule
