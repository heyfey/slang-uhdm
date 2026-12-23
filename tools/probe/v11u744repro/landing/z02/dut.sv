package tp;
  class key; int id; endclass
  class other; endclass
  typedef key key_alias;
  typedef int unsigned num_t;
  class store;
    bit by_key[key];
    function void clear_in_body();
      bit local_by_other[other];
      by_key.delete();
      local_by_other.delete();
    endfunction
    extern function void clear();
    extern task wipe(input int n);
  endclass
  function void store::clear();
    bit a[key];
    bit b[key_alias];
    bit c[num_t];
    a.delete();
    b.delete();
    c.delete();
  endfunction
  task store::wipe(input int n);
    int d[other];
    d.delete();
  endtask
endpackage
import tp::key;
import tp::num_t;
module leaf (input logic a, output logic b);
  import tp::*;
  assign b = a;
endmodule
module dut (input logic a, output logic b);
  import tp::*;
  store s;
  leaf u (.a(a), .b(b));
endmodule
