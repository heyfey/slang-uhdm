package p;
  class ph;
    typedef bit edges_t[ph];
    extern function void get_pred(output edges_t pred_of_succ);
  endclass
  function void ph::get_pred(output edges_t pred_of_succ);
    int n;
    foreach (pred_of_succ[pred]) n++;
  endfunction
endpackage
module top;
  p::ph h;
  initial h = new;
endmodule
