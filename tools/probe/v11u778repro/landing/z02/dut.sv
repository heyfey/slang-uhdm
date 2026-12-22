class cfg;
  static function int idx();
    return 1;
  endfunction
  static function int width(int w);
    return w;
  endfunction
endclass
package p;
  class pc;
    static function int idx();
      return 0;
    endfunction
  endclass
endpackage
interface bus;
  logic [3:0] d[4];
endinterface
module sub (
    bus b,
    output logic [3:0] o
);
  assign o = b.d[cfg::idx()];
endmodule
module top;
  import p::pc;
  typedef cfg alias_t;
  bus b0 ();
  logic [3:0] o0, o1, o2, o3;
  logic [3:0] mem[4];
  sub u0 (
      .b(b0),
      .o(o0)
  );
  assign o1 = b0.d[pc::idx()];
  assign o2 = b0.d[alias_t::idx()];
  assign o3 = u0.b.d[cfg::width(2)] ^ mem[cfg::idx()];
endmodule
