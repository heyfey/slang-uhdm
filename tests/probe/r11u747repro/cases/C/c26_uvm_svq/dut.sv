package p;
  virtual class rbase; endclass
  virtual class rtypes;
    typedef rbase rsrc_sv_q_t[$];
  endclass
  class rpool;
    static function void sort_q(ref rtypes::rsrc_sv_q_t q);
      rtypes::rsrc_sv_q_t svq;
      svq = q;
      q = svq;
    endfunction
  endclass
endpackage
module top; endmodule
