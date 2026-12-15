package p;
  virtual class rbase; endclass
  virtual class rtypes;
    typedef rbase rsrc_sv_q_t[$];
  endclass
  class rpool;
    static function void sort_by_precedence(ref rbase q[$]);
      rtypes::rsrc_sv_q_t all[int];
      rbase r;
      foreach (q[i]) begin
        r = q[i];
        all[i].push_back(r);
      end
    endfunction
  endclass
endpackage
module top; endmodule
