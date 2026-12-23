package p;
  parameter int AW = 16;
  typedef logic [63:0] data_t;
  typedef bit [AW-1:0] addr_t;
  typedef bit [AW/2-1:0] half_t;
  typedef logic signed [7:0] sb_t;
  typedef data_t alias_t;
  typedef int count_t;
  class item;
    data_t d0;
    data_t d1, d2;
    rand addr_t a0;
    static half_t h0;
    sb_t s0;
    alias_t al0;
    count_t c0;
    data_t arr [4];
    addr_t q [$];
    data_t assoc [addr_t];
    function new(data_t d = 64'd1, addr_t a = 16'd2);
      d0 = d;
      a0 = a;
    endfunction
    function data_t get(addr_t at);
      data_t tmp;
      addr_t nxt;
      tmp = d0 + at;
      nxt = at + 16'd1;
      return tmp + nxt;
    endfunction
    function addr_t next(addr_t at, data_t unused);
      return at + 16'd1;
    endfunction
    task put(input data_t v, output addr_t at);
      data_t l0;
      data_t l1;
      l0 = v;
      l1 = l0;
      d1 = l1;
      at = a0;
    endtask
    static function half_t lo(addr_t at);
      return at[AW/2-1:0];
    endfunction
  endclass
  class child extends item;
    data_t extra;
    function new();
      super.new(64'd3, 16'd4);
    endfunction
    function data_t get(addr_t at);
      return extra + super.get(at);
    endfunction
  endclass
endpackage
module dut (input logic [15:0] i, output logic [63:0] o);
  import p::*;
  child c;
  initial begin
    c = new();
    o = c.get(i);
  end
endmodule
