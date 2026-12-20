package p;
  class k; endclass
  class ph;
    typedef bit edges_t[string];
    extern function void get_preds(ref edges_t preds);
  endclass
  function void ph::get_preds(ref edges_t preds);
    preds.delete();
  endfunction
endpackage
module top; endmodule
