package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module mm #(parameter type DT = logic) (input logic i, output logic o);
  if (1) begin : gb
    typedef struct packed { DT [1:0] fld; logic tag; } rec_t;
    rec_t rv;
    assign rv = '0;
  end
  assign o = gb.rv.tag ^ i;
endmodule
module dut (input logic i, output logic o);
  mm u (.i, .o);
endmodule
