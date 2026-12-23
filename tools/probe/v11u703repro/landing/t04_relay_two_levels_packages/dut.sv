package pk;
  typedef struct packed { logic a; logic b; } s_t;
  typedef struct packed { logic [1:0] hi; s_t lo; } w_t;
endpackage
module gch #(parameter type GT = logic) (input GT gi, output GT go);
  GT hold;
  always_comb hold = gi;
  assign go = hold;
endmodule
module ch #(parameter type CT = logic, parameter type CU = CT) (input CT ci, output CT co, output logic cx);
  CT cv;
  CU cu;
  gch #(.GT(CT)) g (.gi(ci), .go(cv));
  always_comb begin
    cu = cv;
    cu.a = ~cv.a;
  end
  assign co = cu;
  assign cx = cv.b;
endmodule
module mid #(parameter type MT = pk::s_t) (input MT mi, output MT mo, output logic mx);
  import pk::*;
  w_t ww;
  MT mv;
  ch #(.CT(MT)) c (.ci(mi), .co(mv), .cx(mx));
  gch #(.GT(w_t)) cw (.gi({2'b0, mi}), .go(ww));
  assign mo.a = mv.a ^ ww.lo.a;
  assign mo.b = mv.b;
endmodule
module dut (input pk::s_t i, output pk::s_t o0, output pk::s_t o1, output logic x0, output logic x1);
  mid m0 (.mi(i), .mo(o0), .mx(x0));
  mid #(.MT(pk::s_t)) m1 (.mi(i), .mo(o1), .mx(x1));
endmodule
