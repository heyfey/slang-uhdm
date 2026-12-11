function automatic logic [3:0] uf;
  input logic [3:0] a;
  reg [$bits(a)-1:0] v;
  v = a;
  uf = v;
endfunction
class C;
  function logic [3:0] m;
    input logic [3:0] a;
    reg [$bits(a)-1:0] v;
    v = a;
    m = v;
  endfunction
  static function logic [3:0] sm;
    input logic [3:0] a;
    reg [$bits(a)-1:0] v;
    v = a;
    sm = v;
  endfunction
endclass
interface ifc;
  function automatic logic [3:0] jf;
    input logic [3:0] a;
    reg [$bits(a)-1:0] v;
    v = a;
    jf = v;
  endfunction
endinterface
module top(input logic [3:0] d, output logic [3:0] o);
  function automatic logic [3:0] mf;
    input logic [3:0] a;
    reg [$bits(a)-1:0] v;
    v = a;
    mf = v;
  endfunction
  ifc i();
  assign o = mf(d) ^ uf(d);
endmodule
