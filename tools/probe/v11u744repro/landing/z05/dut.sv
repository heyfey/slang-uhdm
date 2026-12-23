package base_pkg;
  class phase; int n; endclass
  class comp;
    string nm;
    bit seen[phase];
    function string tag(string s);
      if ({nm, s} == "") return "";
      return {nm, ".", s};
    endfunction
    extern function int crc(bit [31:0] a);
  endclass
  function int comp::crc(bit [31:0] a);
    bit [31:0] c1;
    bit done[phase];
    c1 = a;
    done.delete();
    for (int i = 0; i < 4; i++) c1 = {c1[23:0], c1[31:24]} ^ i;
    return c1[15:0];
  endfunction
endpackage
import base_pkg::*;
package env_pkg;
  import base_pkg::*;
  class env extends comp;
    function string tag2();
      return {tag("a"), tag("b")};
    endfunction
  endclass
endpackage
module dut;
  import env_pkg::*;
  class local_c;
    string s;
    function string twice(); return {s, s}; endfunction
  endclass
  env e;
  phase ph;
  initial begin
    e = new();
    ph = new();
    $display("%s", e.tag2());
  end
endmodule
