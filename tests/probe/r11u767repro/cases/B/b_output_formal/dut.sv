package p;
  class ph;
    typedef bit edges_t[ph];
    extern local function void get_pred(output edges_t pred_of_succ);
  endclass
  function void ph::get_pred(output edges_t pred_of_succ);
    bit done;
    do begin
      done = 1;
      foreach (pred_of_succ[pred]) begin
        done = 0;
      end
    end while (!done);
  endfunction
endpackage
module top;
  p::ph h;
  initial h = new;
endmodule
