package pk;
  class map_c;
    task do_access(input bit [31:0] p, output int n);
      typedef bit bit_q_t[$];
      typedef int four_t[4];
      typedef logic [7:0] byte_t;
      bit_q_t q;
      four_t  f;
      byte_t  b;
      q = bit_q_t'({<<{p}});
      b = byte_t'(p);
      n = q.size() + f[0] + b;
    endtask
    extern task oob(input bit [15:0] p);
  endclass
  task map_c::oob(input bit [15:0] p);
    typedef bit bits_t[];
    bits_t d;
    d = bits_t'({<<{p}});
  endtask
  function automatic int pf(input bit [7:0] p);
    begin : blk
      typedef bit pq_t[$];
      pq_t q;
      q = pq_t'({<<{p}});
      return q.size();
    end
  endfunction
endpackage
module top ();
  import pk::*;
  map_c m;
  initial begin
    typedef int iq_t[$];
    iq_t x;
    x.push_back(1);
  end
endmodule
