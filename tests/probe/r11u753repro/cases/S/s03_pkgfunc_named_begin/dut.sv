package pk;
  function automatic int f(input bit [7:0] p);
    begin : blk
      typedef bit q_t[$];
      q_t q;
      q = q_t'({<<{p}});
      return q.size();
    end
  endfunction
endpackage
module top; endmodule
