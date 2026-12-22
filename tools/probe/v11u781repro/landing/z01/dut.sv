package up;
  parameter W = 64;
  typedef logic [W-1:0] word_t;
  typedef bit [W/2-1:0] half_t;
  class res #(type T = int);
    T v;
  endclass
  class item;
    int id;
  endclass
  class types;
    typedef res #(int) rq_t;
    typedef item it_t;
    typedef res #(word_t) wq_t;
  endclass
  class comp;
    extern function new();
    extern function void build(int n);
    extern task run();
  endclass
  function comp::new();
    types::rq_t rq;
    types::it_t it;
  endfunction
  function void comp::build(int n);
    types::wq_t wq;
    res #(half_t) tmp;
    item plain;
  endfunction
  task comp::run();
    types::rq_t again;
  endtask
endpackage
package bp;
  import up::*;
  class bc extends comp;
    extern function void more();
  endclass
  function void bc::more();
    types::rq_t mine;
  endfunction
endpackage
package cp;
  import up::*;
  import bp::*;
  int k;
endpackage
package dp;
  import bp::*;
  import up::*;
  int j;
endpackage
module top;
  import cp::*;
  bp::bc c;
  initial begin
    c = new;
    $display(k, dp::j);
  end
endmodule
