package pa;
  parameter int A = 3;
  parameter int B = 5;
  localparam logic [3:0] C = 4'd9;
  typedef logic [A-1:0] vec_t;
endpackage
package pb;
  parameter int A = 7;
  parameter int D = 11;
endpackage
import pa::A;
import pa::*;
import pb::D;
class base_c;
  int k = A;
  function int get(); return k + B; endfunction
endclass
class item_c #(int N = A) extends base_c;
  vec_t v;
  function int span(); return N + D; endfunction
endclass
interface bus_if;
  logic [A-1:0] d;
  logic [B-1:0] e;
endinterface
module leaf (output logic [7:0] o);
  item_c #(4) h;
  assign o = A + B + C + D;
endmodule
module y01 (output logic [7:0] o0, o1);
  import pb::A;
  bus_if bi ();
  leaf u0 (o0);
  assign o1 = A + D;
endmodule
