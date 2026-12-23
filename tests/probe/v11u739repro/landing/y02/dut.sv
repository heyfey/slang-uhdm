package p;
  parameter int AW = 16;
  typedef logic [63:0] data_t;
  typedef bit [AW-1:0] addr_t;
  class reg_c;
    data_t value;
    extern function new();
    extern function data_t get();
    extern function data_t get_plus(addr_t at);
    extern function addr_t where(data_t v);
    extern function int plain();
    extern function void set(data_t v);
    extern task run(output data_t v);
    extern static function data_t zero();
    extern virtual function data_t vget();
  endclass
  function reg_c::new();
    value = 64'd5;
  endfunction
  function data_t reg_c::get();
    return value;
  endfunction
  function data_t reg_c::get_plus(addr_t at);
    get_plus = value;
    get_plus = get_plus + at;
  endfunction
  function addr_t reg_c::where(data_t v);
    where = v[AW-1:0];
    if (where == 16'd0) where = 16'd1;
    return where;
  endfunction
  function int reg_c::plain();
    plain = 3;
    return plain + 1;
  endfunction
  function void reg_c::set(data_t v);
    value = v;
  endfunction
  task reg_c::run(output data_t v);
    v = value;
  endtask
  function data_t reg_c::zero();
    zero = 64'd0;
  endfunction
  function data_t reg_c::vget();
    vget = value;
    vget = vget ^ 64'd1;
    vget = vget + 64'd2;
  endfunction
  function automatic data_t pkg_fn(addr_t at);
    pkg_fn = at;
    pkg_fn = pkg_fn + 64'd1;
  endfunction
endpackage
module dut (input logic [15:0] i, output logic [63:0] o, output logic [63:0] m);
  import p::*;
  reg_c r;
  function automatic data_t mod_fn(addr_t at);
    mod_fn = at;
    mod_fn = mod_fn + 64'd1;
  endfunction
  initial begin
    r = new();
    o = r.get_plus(i) + r.vget() + pkg_fn(i);
  end
  assign m = mod_fn(i);
endmodule
