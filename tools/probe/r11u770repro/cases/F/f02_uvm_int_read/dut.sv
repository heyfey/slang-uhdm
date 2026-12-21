`include "f02_defs.svh"
package p;
  typedef logic signed [63:0] uvm_integral_t;
  typedef logic signed [4095:0] uvm_bitstream_t;
  class uvm_resource_base;
  endclass
  class uvm_resource #(type T = int) extends uvm_resource_base;
    T val;
    function T read(uvm_resource_base accessor = null);
      return val;
    endfunction
  endclass
  class comp extends uvm_resource_base;
    int recording_detail;
    extern function new();
  endclass
  function comp::new();
    if (recording_detail > 0) begin
      uvm_resource_base rsrc;
      bit found;
      `uvm_resource_builtin_int_read(found, rsrc, recording_detail, this);
    end
  endfunction
`include "f02_spec.svh"
endpackage
import p::*;
class C extends comp;
endclass
module top;
  C c = new;
endmodule
