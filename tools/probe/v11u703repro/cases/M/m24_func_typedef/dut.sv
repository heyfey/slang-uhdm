package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module mm #(parameter type DT = logic) (input logic i, output logic o);
  function automatic logic fz(logic x);
    typedef struct packed { DT [1:0] fld; logic tag; } rec_t;
    rec_t t;
    t = '0;
    return t.tag ^ x;
  endfunction
  assign o = fz(i);
endmodule
module dut (input logic i, output logic o);
  mm u (.i, .o);
endmodule
