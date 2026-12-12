package q;
  typedef struct packed { logic [7:0] WIDTH; logic [2:0] kind; } cfg_s;
  parameter cfg_s TBL [2] = '{'{WIDTH: 8'd10, kind: 3'b101}, '{WIDTH: 8'd20, kind: 3'b010}};
endpackage
module dut import q::*; (input logic i, output logic [10:0] o);
  function automatic logic [10:0] f(input logic s);
    return TBL[s];
  endfunction
  assign o = f(i);
endmodule
